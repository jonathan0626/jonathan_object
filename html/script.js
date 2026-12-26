(() => {
    'use strict';

    const panel = document.getElementById('propTextContainer');
    const heading = document.getElementById('propTitle');
    const body = document.getElementById('propDescription');
    const hint = document.getElementById('propCloseHint');
    let hideTimer;
    panel.hidden = true;

    function updateText(element, value) {
        element.textContent = typeof value === 'string' ? value : '';
        element.hidden = !element.textContent;
    }

    function fitDescription() {
        if (panel.hidden || body.hidden) return;
        // The overlay never takes mouse focus. Avoid relying on scrolling.
        const size = Math.min(40, Math.max(10, Number(body.dataset.size)));
        body.style.fontSize = size + 'px';
        if (panel.scrollHeight <= panel.clientHeight) return;
        let low = 10;
        let high = Math.floor(size);
        while (low < high) {
            const mid = Math.ceil((low + high) / 2);
            body.style.fontSize = mid + 'px';
            if (panel.scrollHeight > panel.clientHeight) high = mid - 1;
            else low = mid;
        }
        body.style.fontSize = low + 'px';
    }

    function finishHide() {
        if (panel.classList.contains('hide')) panel.hidden = true;
    }

    function hide() {
        if (panel.hidden || panel.classList.contains('hide')) return;
        panel.classList.remove('show');
        panel.classList.add('hide');
        // A transition may be suppressed by reduced motion or a suspended frame.
        hideTimer = setTimeout(finishHide, 200);
    }

    panel.addEventListener('transitionend', event => {
        if (event.target === panel && event.propertyName === 'opacity') finishHide();
    });

    window.addEventListener('message', ({ data }) => {
        if (!data || typeof data !== 'object') return;
        if (data.action === 'hideText') return hide();
        if (data.action !== 'showText') return;

        clearTimeout(hideTimer);
        updateText(heading, data.title);
        updateText(body, data.description);
        hint.hidden = !data.showCloseHint;
        const size = Number(data.size);
        body.dataset.size = Number.isFinite(size) && size > 0 ? size : 14;

        panel.classList.remove('hide');
        if (heading.hidden && body.hidden) {
            panel.hidden = true;
            panel.classList.remove('show');
            return;
        }
        panel.hidden = false;
        if (body.hidden) void panel.offsetWidth;
        else fitDescription();
        panel.classList.add('show');
    });

    window.addEventListener('resize', fitDescription);
    // A stationary player gets no further proximity updates if startup races Lua.
    async function ready(retries = 3) {
        if (!panel.hidden) return;
        const controller = new AbortController();
        const timer = setTimeout(() => controller.abort(), 2000);
        try {
            const response = await fetch('https://' + GetParentResourceName() + '/ready', {
                method: 'POST',
                signal: controller.signal,
                headers: { 'Content-Type': 'application/json' },
                body: '{}'
            });
            if (!response.ok) throw new Error('Prompt sync failed');
        } catch {
            if (retries) setTimeout(() => ready(retries - 1), 500);
        } finally {
            clearTimeout(timer);
        }
    }
    if (typeof GetParentResourceName === 'function') ready();
})();
