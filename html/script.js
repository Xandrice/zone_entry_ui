const popup = document.getElementById('zone-popup');
const zoneName = document.getElementById('zone-name');

let hideTimer = null;
const displayMs = 3000;

function showZone(zone) {
    zoneName.textContent = zone;

    popup.classList.remove('hidden');
    popup.classList.add('visible');

    if (hideTimer) {
        clearTimeout(hideTimer);
    }

    hideTimer = setTimeout(() => {
        popup.classList.remove('visible');
        popup.classList.add('hidden');
    }, displayMs);
}

window.addEventListener('message', (event) => {
    const data = event.data;
    if (!data || data.action !== 'showZone' || !data.zone) return;
    showZone(data.zone);
});
