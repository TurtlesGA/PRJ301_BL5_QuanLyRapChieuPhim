(function () {
    'use strict';

    function pad2(num) {
        return num < 10 ? '0' + num : String(num);
    }

    function parseTargetDate(dateStr) {
        if (!dateStr) return null;
        const clean = dateStr.trim().substring(0, 10);
        const parts = clean.split('-');
        if (parts.length !== 3) return null;
        const year = parseInt(parts[0], 10);
        const month = parseInt(parts[1], 10) - 1;
        const day = parseInt(parts[2], 10);
        if (isNaN(year) || isNaN(month) || isNaN(day)) return null;
        return new Date(year, month, day, 0, 0, 0, 0).getTime();
    }

    function updateBand(band, now) {
        const target = parseTargetDate(band.getAttribute('data-release-date'));
        const digitsEl = band.querySelector('.svc-countdown-digits');
        if (!digitsEl) return;

        if (!target || target <= now) {
            digitsEl.textContent = '00 : 00 : 00 : 00';
            return;
        }

        const totalSeconds = Math.floor((target - now) / 1000);
        const days = Math.floor(totalSeconds / 86400);
        const hours = Math.floor((totalSeconds % 86400) / 3600);
        const minutes = Math.floor((totalSeconds % 3600) / 60);
        const seconds = totalSeconds % 60;

        digitsEl.textContent = pad2(days) + ' : ' + pad2(hours) + ' : ' + pad2(minutes) + ' : ' + pad2(seconds);
    }

    document.addEventListener('DOMContentLoaded', function () {
        const bands = Array.from(document.querySelectorAll('.svc-countdown-band[data-release-date]'));
        if (!bands.length) return;

        function tick() {
            const now = Date.now();
            bands.forEach(function (band) {
                updateBand(band, now);
            });
        }

        tick();
        setInterval(tick, 1000);
    });

    window.SVCCountdown = {
        startTimer: function (clockEl, defaultSeconds, onExpire) {
            if (!clockEl) return;
            const expiresAttr = Number(clockEl.getAttribute('data-expires-at') || 0);
            const targetMs = expiresAttr > 0 ? expiresAttr : (Date.now() + (defaultSeconds || 600) * 1000);

            function getRemaining() {
                return Math.max(0, Math.floor((targetMs - Date.now()) / 1000));
            }

            function render(rem) {
                clockEl.textContent = pad2(Math.floor(rem / 60)) + ':' + pad2(rem % 60);
            }

            const firstRem = getRemaining();
            render(firstRem);
            if (firstRem <= 0) {
                if (typeof onExpire === 'function') onExpire();
                return;
            }

            const timer = setInterval(function () {
                const rem = getRemaining();
                if (rem <= 0) {
                    clearInterval(timer);
                    clockEl.textContent = '00:00';
                    if (typeof onExpire === 'function') onExpire();
                    return;
                }
                render(rem);
            }, 1000);
        }
    };
})();
