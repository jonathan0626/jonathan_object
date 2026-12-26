const test = require('node:test');
const assert = require('node:assert/strict');
const { readFileSync } = require('node:fs');
const { join } = require('node:path');
const { runInNewContext } = require('node:vm');

const html = readFileSync(join(__dirname, '../html/index.html'), 'utf8');
const source = readFileSync(join(__dirname, '../html/script.js'), 'utf8');

function fixture(bridge = {}) {
    const events = {};
    const timers = new Map();
    const nodes = {};
    let nextId = 0;
    for (const [, id] of html.matchAll(/id="([^"]+)"/g)) {
        const classes = new Set();
        nodes[id] = {
            style: {}, dataset: {},
            addEventListener(name, fn) { events[name] = fn; },
            classList: {
                add: cls => classes.add(cls),
                remove: cls => classes.delete(cls),
                contains: cls => classes.has(cls)
            }
        };
    }
    runInNewContext(source, {
        AbortController, ...bridge,
        document: { getElementById: id => nodes[id] },
        window: { addEventListener(name, fn) { events[name] = fn; } },
        setTimeout(fn) { timers.set(++nextId, fn); return nextId; },
        clearTimeout(id) { timers.delete(id); }
    });
    return {
        panel: nodes.propTextContainer, title: nodes.propTitle,
        body: nodes.propDescription, hint: nodes.propCloseHint, events, timers,
        send: data => events.message({ data }),
        finishTimers: () => { for (const [id, fn] of [...timers]) { timers.delete(id); fn(); } }
    };
}

test('a stalled startup retries until a label arrives, without polling a visible panel', async () => {
    const calls = [];
    const ui = fixture({
        GetParentResourceName: () => 'props',
        fetch(url, {signal}) {
            calls.push(url);
            return new Promise((_, reject) => signal.addEventListener('abort', reject));
        }
    });
    ui.finishTimers();
    await new Promise(setImmediate);
    ui.finishTimers();
    assert.deepEqual(calls, ['https://props/ready', 'https://props/ready']);
    ui.finishTimers();
    await new Promise(setImmediate);
    ui.send({action: 'showText', title: 'Welcome'});
    ui.finishTimers();
    assert.equal(ui.title.textContent, 'Welcome');
    assert.equal(calls.length, 2);
    assert.equal(ui.timers.size, 0);
});

test('a delayed fade-out cannot hide the next label', () => {
    const { panel, title, send, events, finishTimers } = fixture();
    assert(panel.hidden);
    send({ action: 'showText', title: 'First' });
    send({ action: 'hideText' });
    send({ action: 'showText', title: 'Second' });
    events.transitionend({ target: panel, propertyName: 'opacity' });
    finishTimers();
    assert.equal(panel.hidden, false);
    assert.equal(title.textContent, 'Second');
    assert(panel.classList.contains('show'));
    send({ action: 'hideText' });
    finishTimers();
    assert(panel.hidden);
});

test('long titles and line breaks survive as text and empty fields disappear', () => {
    const { panel, title, body, hint, send } = fixture();
    const long = '採集工具合成台'.repeat(12) + '<b>Test</b>';
    send({ action: 'showText', title: long, description: 'First\nSecond', showCloseHint: true });
    assert.equal(title.textContent, long);
    assert.equal(body.textContent, 'First\nSecond');
    assert.equal(hint.hidden, false);
    send({ action: 'showText', description: 'Details only' });
    assert(title.hidden && hint.hidden && !panel.hidden);
    send({ action: 'showText' });
    assert(panel.hidden);
});

test('invalid sizes fall back and explicit sizes stay within bounds', () => {
    const { body, send } = fixture();
    for (const [size, expected] of [[0, 14], ['oops', 14], [5, 10], [19, 19], [200, 40]]) {
        send({ action: 'showText', description: 'Description', size });
        assert.equal(body.style.fontSize, expected + 'px');
    }
});

test('text shrinks to fit and recovers the requested size on resize', () => {
    const { panel, body, send, events } = fixture();
    Object.defineProperty(panel, 'scrollHeight', {
        get() { return 70 + parseFloat(body.style.fontSize) * 9; }
    });
    panel.clientHeight = 220;
    send({ action: 'showText', description: 'Many lines', size: 24 });
    assert.equal(body.style.fontSize, '16px');
    panel.clientHeight = 600;
    events.resize();
    assert.equal(body.style.fontSize, '24px');
});
