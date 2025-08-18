window.addEventListener('message', function(event) {
    const data = event.data;
    const container = document.getElementById('propTextContainer');
    const titleElement = document.getElementById('propTitle');
    const descriptionElement = document.getElementById('propDescription');
    const closeHintElement = document.getElementById('propCloseHint');

    if (data.action === 'showText') {
        titleElement.innerText = data.title || '';
        descriptionElement.innerText = data.description || '';

        if (data.size) {
            descriptionElement.style.fontSize = data.size + "px";
        } else {
            descriptionElement.style.fontSize = "14px";
        }

        // 顯示「按 X 鍵關閉」提示
        if (data.showCloseHint) {
            closeHintElement.innerText = "按 X 關閉";
            closeHintElement.style.display = "block";
        } else {
            closeHintElement.innerText = "";
            closeHintElement.style.display = "none";
        }

        // 顯示並淡入
        container.style.display = 'block';
        setTimeout(() => {
            container.classList.remove('hide');
            container.classList.add('show');
        }, 10);
    }

    if (data.action === 'hideText') {
        // 淡出並隱藏
        container.classList.remove('show');
        container.classList.add('hide');
        setTimeout(() => {
            container.style.display = 'none';
        }, 500); // 與 CSS transition 時間一致
    }
});
