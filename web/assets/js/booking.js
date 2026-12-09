(function () {
    'use strict';

    const MAX_SEATS = 10;
    const SEAT_HOLD_SECONDS = 10 * 60;

    function t(key, fallback) {
        if (window.SVCI18n && typeof window.SVCI18n.t === 'function') {
            return window.SVCI18n.t(key, fallback);
        }
        return fallback;
    }

    function formatCurrency(num) {
        return Math.round(num).toLocaleString('vi-VN') + '\u0111';
    }

    function setupShowtimeTabs() {
        const tabBar = document.getElementById('svcDateTabs');
        if (!tabBar) return;

        const tabs = tabBar.querySelectorAll('.svc-date-tab');
        const panels = document.querySelectorAll('.svc-showtime-day-panel');

        tabs.forEach(tab => {
            tab.addEventListener('click', () => {
                const idx = tab.getAttribute('data-date-idx');
                tabs.forEach(tb => tb.classList.toggle('active', tb === tab));
                panels.forEach(p => p.classList.toggle('active', p.getAttribute('data-date-panel') === idx));
            });
        });
    }

    function startCountdown(clockEl, initialSeconds, onExpire) {
        if (window.SVCCountdown && typeof window.SVCCountdown.startTimer === 'function') {
            window.SVCCountdown.startTimer(clockEl, initialSeconds, onExpire);
            return;
        }
        if (!clockEl) return;
        const expiresAttr = Number(clockEl.getAttribute('data-expires-at') || 0);
        const targetMs = expiresAttr > 0 ? expiresAttr : (Date.now() + initialSeconds * 1000);

        function getRemaining() {
            return Math.max(0, Math.floor((targetMs - Date.now()) / 1000));
        }

        function render(rem) {
            const m = String(Math.floor(rem / 60)).padStart(2, '0');
            const s = String(rem % 60).padStart(2, '0');
            clockEl.textContent = m + ':' + s;
        }

        const firstRem = getRemaining();
        render(firstRem);
        if (firstRem <= 0) {
            if (typeof onExpire === 'function') onExpire();
            return;
        }

        const timer = setInterval(() => {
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

    function setupSeatSelection() {
        const matrix = document.getElementById('svcSeatMatrix');
        if (!matrix) return;

        const timerBox = document.getElementById('svcSeatTimerBox');
        const clockEl = document.getElementById('svcCountdownClock');
        const alertBox = document.getElementById('svcSeatAlert');
        const alertText = document.getElementById('svcSeatAlertText');
        const selectedIdsInput = document.getElementById('svcSelectedSeatIds');
        const selectedTextEl = document.getElementById('svcSelectedSeatsText');
        const totalTextEl = document.getElementById('svcSelectedTotalText');
        const submitBtn = document.getElementById('svcProceedCheckoutBtn');

        const selectedIds = new Set();

        function showAlert(msg) {
            if (!alertBox || !alertText) return;
            alertText.textContent = msg;
            alertBox.classList.add('visible');
        }

        function hideAlert() {
            if (alertBox) alertBox.classList.remove('visible');
        }

        function getRowState(row) {
            const rowButtons = Array.from(matrix.querySelectorAll('.svc-seat-btn[data-row="' + row + '"]'));
            const maxCol = rowButtons.reduce((m, b) => Math.max(m, Number(b.getAttribute('data-col'))), 0);
            const bookedCols = new Set();
            const selectedCols = [];
            rowButtons.forEach(b => {
                const col = Number(b.getAttribute('data-col'));
                const id = Number(b.getAttribute('data-seat-id'));
                if (b.classList.contains('is-booked') || b.classList.contains('is-locked-other')) bookedCols.add(col);
                if (selectedIds.has(id)) selectedCols.push(col);
            });
            selectedCols.sort((a, b) => a - b);
            return { maxCol, bookedCols, selectedCols };
        }

        function validateProposedRow(row, candidateCol, isAdding) {
            const { maxCol, bookedCols, selectedCols } = getRowState(row);
            const nextCols = isAdding
                ? [...selectedCols, candidateCol].sort((a, b) => a - b)
                : selectedCols.filter(c => c !== candidateCol);

            if (!isAdding && selectedCols.length >= 3) {
                const minOld = selectedCols[0];
                const maxOld = selectedCols[selectedCols.length - 1];
                if (candidateCol > minOld && candidateCol < maxOld) {
                    return t('booking.errDeselectOrder',
                        'Quý khách vui lòng hủy ghế lần lượt từ ngoài vào trong (không hủy ghế ở giữa ' + row + candidateCol + ').')
                        .replace('{seat}', row + candidateCol);
                }
            }

            if (nextCols.length === 0) return null;

            const minCol = nextCols[0];
            const maxSelCol = nextCols[nextCols.length - 1];
            for (let c = minCol; c <= maxSelCol; c++) {
                if (!nextCols.includes(c)) {
                    return t('booking.errNoGapBetween',
                        'Vui lòng chọn ghế liền kề trên hàng ' + row + ', không bỏ trống ghế ở giữa.');
                }
            }

            if (minCol === 2 && !bookedCols.has(1)) {
                return t('booking.errSingleEdge',
                    'Không được để trống 1 ghế lẻ ngoài cùng bên phải/trái (' + row + '1).');
            }
            if (maxSelCol === maxCol - 1 && !bookedCols.has(maxCol)) {
                return t('booking.errSingleEdge',
                    'Không được để trống 1 ghế lẻ ngoài cùng (' + row + maxCol + ').');
            }
            if (minCol > 2 && bookedCols.has(minCol - 2) && !bookedCols.has(minCol - 1)) {
                return t('booking.errSingleBookedGap',
                    'Không được để trống 1 ghế lẻ ở giữa các ghế đã đặt.');
            }
            if (maxSelCol <= maxCol - 2 && bookedCols.has(maxSelCol + 2) && !bookedCols.has(maxSelCol + 1)) {
                return t('booking.errSingleBookedGap',
                    'Không được để trống 1 ghế lẻ ở giữa các ghế đã đặt.');
            }
            return null;
        }

        const audienceSelect = document.getElementById('svcAudienceSelect');
        const audienceInput = document.getElementById('svcAudienceInput');
        const baseAdj = Number(matrix.getAttribute('data-base-adj') || 0);
        const u22Adj = Number(matrix.getAttribute('data-u22-adj') || 0);

        function computeDynamicPrice(btn) {
            const rawSeatPrice = Number(btn.getAttribute('data-price') || 0);
            const isU22 = audienceSelect && audienceSelect.value === 'U22_STUDENT';
            const finalPrice = rawSeatPrice + baseAdj + (isU22 ? u22Adj : 0);
            return Math.max(30000, finalPrice);
        }

        function refreshSummary() {
            const selectedBtns = Array.from(matrix.querySelectorAll('.svc-seat-btn.is-selected'));
            const labels = selectedBtns.map(b => b.getAttribute('data-label'));
            const ids = selectedBtns.map(b => b.getAttribute('data-seat-id'));
            const total = selectedBtns.reduce((sum, b) => sum + computeDynamicPrice(b), 0);

            if (audienceInput && audienceSelect) {
                audienceInput.value = audienceSelect.value;
            }
            selectedIdsInput.value = ids.join(',');
            selectedTextEl.textContent = labels.length ? labels.join(', ') : '--';
            totalTextEl.textContent = formatCurrency(total);
            submitBtn.disabled = labels.length === 0;
        }

        if (audienceSelect) {
            audienceSelect.addEventListener('change', refreshSummary);
        }

        matrix.addEventListener('click', (e) => {
            const btn = e.target.closest('.svc-seat-btn');
            if (!btn || btn.disabled || btn.classList.contains('is-booked') || btn.classList.contains('is-locked-other')) return;

            const seatId = Number(btn.getAttribute('data-seat-id'));
            const row = btn.getAttribute('data-row');
            const col = Number(btn.getAttribute('data-col'));
            const isSelected = selectedIds.has(seatId);

            if (!isSelected && selectedIds.size >= MAX_SEATS) {
                showAlert(t('booking.errMaxSeats', 'Mỗi lần giao dịch trực tuyến chỉ được chọn tối đa 10 ghế.'));
                return;
            }

            const ruleError = validateProposedRow(row, col, !isSelected);
            if (ruleError) {
                showAlert(ruleError);
                return;
            }

            hideAlert();
            if (isSelected) {
                selectedIds.delete(seatId);
                btn.classList.remove('is-selected');
            } else {
                selectedIds.add(seatId);
                btn.classList.add('is-selected');
            }
            refreshSummary();
        });

        startCountdown(clockEl, SEAT_HOLD_SECONDS, () => {
            const showtimeId = matrix.getAttribute('data-showtime-id');
            if (showtimeId && navigator.sendBeacon) {
                const ctx = typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '';
                navigator.sendBeacon(ctx + '/api/seats/unlock', new URLSearchParams({ showtimeId: String(showtimeId) }));
            }
            alert(t('booking.errTimeExpired', 'Đã hết 10 phút giữ ghế. Vui lòng chọn lại suất chiếu!'));
            const expireUrl = timerBox ? timerBox.getAttribute('data-expire-url') : '';
            if (expireUrl) window.location.href = expireUrl;
        });
    }

    function setupAutoUnlockOnLeave(formEl) {
        if (!formEl) return;
        const showtimeInput = formEl.querySelector('input[name="showtimeId"]');
        const showtimeId = showtimeInput ? showtimeInput.value : '';
        if (!showtimeId) return;

        let isAdvancing = false;
        formEl.addEventListener('submit', () => {
            isAdvancing = true;
        });

        window.addEventListener('pagehide', () => {
            if (isAdvancing) return;
            const ctx = typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '';
            const payload = new URLSearchParams({ showtimeId: String(showtimeId) });
            if (navigator.sendBeacon) {
                navigator.sendBeacon(ctx + '/api/seats/unlock', payload);
            }
        });
    }

    function setupCheckout() {
        const form = document.getElementById('svcCheckoutForm');
        if (!form) return;

        setupAutoUnlockOnLeave(form);

        const agreeBox = document.getElementById('svcAgreeTermsCheckbox');
        const payBtn = document.getElementById('svcConfirmPayBtn');
        const pmOptions = form.querySelectorAll('.svc-pm-option');

        function syncButton() {
            const checkedMethod = form.querySelector('input[name="paymentMethod"]:checked');
            payBtn.disabled = !(checkedMethod && agreeBox && agreeBox.checked);
        }

        pmOptions.forEach(opt => {
            const radio = opt.querySelector('input[type="radio"]');
            if (!radio) return;
            radio.addEventListener('change', () => {
                pmOptions.forEach(o => o.classList.remove('active'));
                opt.classList.add('active');
                syncButton();
            });
        });

        if (agreeBox) {
            agreeBox.addEventListener('change', syncButton);
        }
        syncButton();
    }

    function setupComboSelection() {
        const list = document.getElementById('svcComboList') || document.getElementById('svcStandaloneComboList');
        if (!list) return;

        const MAX_COMBO_QTY = 8;
        const ticketTotal = Number(list.getAttribute('data-ticket-total') || 0);
        const comboTotalEl = document.getElementById('svcComboTotalText');
        const grandTotalEl = document.getElementById('svcGrandTotalText');
        const comboDataInput = document.getElementById('svcComboDataInput');
        const comboClockEl = document.getElementById('svcComboCountdown');
        const comboTimerBox = document.getElementById('svcComboTimerBox');
        const standaloneSubmitBtn = document.getElementById('svcStandaloneContinueBtn');
        const bookingComboForm = document.querySelector('form[action*="/booking/checkout"]');
        if (bookingComboForm) {
            setupAutoUnlockOnLeave(bookingComboForm);
        }

        if (comboClockEl) {
            startCountdown(comboClockEl, SEAT_HOLD_SECONDS, () => {
                const comboForm = document.querySelector('form[action*="/booking/checkout"]');
                const stInp = comboForm ? comboForm.querySelector('input[name="showtimeId"]') : null;
                if (stInp && stInp.value && navigator.sendBeacon) {
                    const ctx = typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '';
                    navigator.sendBeacon(ctx + '/api/seats/unlock', new URLSearchParams({ showtimeId: String(stInp.value) }));
                }
                alert(t('booking.errTimeExpired', 'Đã hết 10 phút giữ ghế. Vui lòng chọn lại suất chiếu!'));
                const expireUrl = comboTimerBox ? comboTimerBox.getAttribute('data-expire-url') : '';
                if (expireUrl) window.location.href = expireUrl;
            });
        }

        function recalculate() {
            let comboTotal = 0;
            const entries = [];
            list.querySelectorAll('.svc-combo-card').forEach(card => {
                const qty = Number(card.querySelector('.svc-qty-val').textContent || 0);
                const price = Number(card.getAttribute('data-price') || 0);
                const comboId = card.getAttribute('data-combo-id');
                if (qty > 0) {
                    comboTotal += qty * price;
                    entries.push(comboId + ':' + qty);
                }
            });
            if (comboDataInput) comboDataInput.value = entries.join(',');
            if (comboTotalEl) comboTotalEl.textContent = formatCurrency(comboTotal);
            if (grandTotalEl) grandTotalEl.textContent = formatCurrency(ticketTotal + comboTotal);
            if (standaloneSubmitBtn) standaloneSubmitBtn.disabled = entries.length === 0;
        }

        list.addEventListener('click', (e) => {
            const minusBtn = e.target.closest('.svc-qty-minus');
            const plusBtn = e.target.closest('.svc-qty-plus');
            if (!minusBtn && !plusBtn) return;

            const card = e.target.closest('.svc-combo-card');
            const valEl = card.querySelector('.svc-qty-val');
            const mBtn = card.querySelector('.svc-qty-minus');
            const pBtn = card.querySelector('.svc-qty-plus');
            let qty = Number(valEl.textContent || 0);

            if (plusBtn && qty < MAX_COMBO_QTY) qty += 1;
            if (minusBtn && qty > 0) qty -= 1;

            valEl.textContent = String(qty);
            mBtn.disabled = qty <= 0;
            pBtn.disabled = qty >= MAX_COMBO_QTY;
            card.classList.toggle('active', qty > 0);
            recalculate();
        });
    }

    function setupQrCountdown() {
        const qrClock = document.getElementById('svcQrCountdown');
        if (!qrClock) return;
        startCountdown(qrClock, SEAT_HOLD_SECONDS, () => {
            qrClock.textContent = '00:00';
        });
    }

    document.addEventListener('DOMContentLoaded', () => {
        setupShowtimeTabs();
        setupSeatSelection();
        setupComboSelection();
        setupCheckout();
        setupQrCountdown();
    });
})();
