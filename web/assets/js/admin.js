(function () {
    'use strict';

    const ctx = () => (typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '');

    function isEn() {
        if (window.SVCI18n && typeof window.SVCI18n.getLang === 'function') {
            return window.SVCI18n.getLang() === 'en';
        }
        return document.documentElement.getAttribute('data-svc-lang') === 'en';
    }

    function pad2(n) {
        return n < 10 ? '0' + n : String(n);
    }

    function setupPendingCountdowns() {
        const timers = document.querySelectorAll('.svc-ticket-timer[data-pending-expires]');
        if (!timers.length) return;

        function tick() {
            const now = Date.now();
            timers.forEach(function (el) {
                const exp = Number(el.getAttribute('data-pending-expires') || 0);
                if (!exp) return;
                const diffSec = Math.max(0, Math.floor((exp - now) / 1000));
                if (diffSec <= 0) {
                    el.textContent = isEn() ? 'Expired' : 'H\u1ebft h\u1ea1n';
                } else {
                    el.textContent = pad2(Math.floor(diffSec / 60)) + ':' + pad2(diffSec % 60);
                }
            });
        }

        tick();
        setInterval(tick, 1000);
    }

    function setupSidebarDrawer() {
        const btn = document.getElementById('svcAdminSidebarToggle');
        const sidebar = document.getElementById('svcAdminSidebar');
        const backdrop = document.getElementById('svcAdminBackdrop');
        if (!btn || !sidebar || !backdrop) return;

        function close() {
            sidebar.classList.remove('open');
            backdrop.classList.remove('open');
        }

        btn.addEventListener('click', function () {
            sidebar.classList.toggle('open');
            backdrop.classList.toggle('open');
        });
        backdrop.addEventListener('click', close);
        window.addEventListener('resize', function () {
            if (window.innerWidth > 1024) close();
        });
    }

    function setupUserMenu() {
        const menu = document.getElementById('svcAdminUserMenu');
        const trigger = document.getElementById('svcAdminUserTrigger');
        const logoutBtn = document.getElementById('svcAdminLogoutBtn');

        if (menu && trigger) {
            trigger.addEventListener('click', function (e) {
                e.stopPropagation();
                menu.classList.toggle('open');
            });
            document.addEventListener('click', function (e) {
                if (!menu.contains(e.target)) {
                    menu.classList.remove('open');
                }
            });
        }

        if (logoutBtn) {
            logoutBtn.addEventListener('click', async function () {
                try {
                    await fetch(ctx() + '/auth/logout', {
                        method: 'POST',
                        headers: { 'X-Requested-With': 'XMLHttpRequest' }
                    });
                } catch (e) {}
                try { localStorage.removeItem('svc_admin_nav_groups'); } catch (e) {}
                window.location.href = ctx() + '/StarlightViewCinemaPRJ301';
            });
        }
    }

    function setupConfirmForms() {
        document.querySelectorAll('.svc-admin-confirm-form').forEach(function (form) {
            form.addEventListener('submit', function (e) {
                e.preventDefault();
                const type = form.getAttribute('data-confirm-type') || 'delete';
                const targetName = form.getAttribute('data-target-name') || '';
                const en = isEn();

                let title = en ? 'Confirm action?' : 'X\u00e1c nh\u1eadn thao t\u00e1c?';
                let text = targetName;
                let confirmText = en ? 'Confirm' : 'X\u00e1c nh\u1eadn';
                let confirmColor = '#e11d48';

                if (type === 'lock') {
                    title = en ? 'Lock this account?' : 'Kh\u00f3a t\u00e0i kho\u1ea3n n\u00e0y?';
                    text = (en ? 'User will not be able to sign in: ' : 'Ng\u01b0\u1eddi d\u00f9ng s\u1ebd kh\u00f4ng th\u1ec3 \u0111\u0103ng nh\u1eadp: ') + targetName;
                    confirmText = en ? 'Lock Account' : 'Kh\u00f3a';
                } else if (type === 'unlock') {
                    title = en ? 'Unlock this account?' : 'M\u1edf kh\u00f3a t\u00e0i kho\u1ea3n?';
                    text = (en ? 'Restore login access for: ' : 'Kh\u00f4i ph\u1ee5c quy\u1ec1n \u0111\u0103ng nh\u1eadp cho: ') + targetName;
                    confirmText = en ? 'Unlock' : 'M\u1edf kh\u00f3a';
                    confirmColor = '#10b981';
                } else if (type === 'delete') {
                    title = en ? 'Delete permanently?' : 'X\u00e1c nh\u1eadn x\u00f3a?';
                    text = (en ? 'This action cannot be undone: ' : 'Thao t\u00e1c n\u00e0y kh\u00f4ng th\u1ec3 ho\u00e0n t\u00e1c: ') + targetName;
                    confirmText = en ? 'Delete' : 'X\u00f3a';
                } else if (type === 'cancel-order') {
                    title = en ? 'Cancel this order?' : 'H\u1ee7y \u0111\u01a1n h\u00e0ng n\u00e0y?';
                    text = (en ? 'Seats/order will be cancelled and released: ' : '\u0110\u01a1n s\u1ebd b\u1ecb h\u1ee7y v\u00e0 nh\u1ea3 gh\u1ebf (n\u1ebfu l\u00e0 v\u00e9): ') + targetName;
                    confirmText = en ? 'Cancel Order' : 'H\u1ee7y \u0111\u01a1n';
                } else if (type === 'toggle-room') {
                    title = en ? 'Change room status?' : '\u0110\u1ed5i tr\u1ea1ng th\u00e1i ph\u00f2ng?';
                    text = targetName;
                    confirmText = en ? 'Confirm' : 'X\u00e1c nh\u1eadn';
                    confirmColor = '#f5b731';
                } else if (type === 'toggle-item') {
                    title = en ? 'Change status?' : '\u0110\u1ed5i tr\u1ea1ng th\u00e1i m\u1ee5c n\u00e0y?';
                    text = targetName;
                    confirmText = en ? 'Confirm' : 'X\u00e1c nh\u1eadn';
                    confirmColor = '#f5b731';
                } else if (type === 'cleanup-expired') {
                    title = en ? 'Clean up expired movies & showtimes?' : 'D\u1ecdn d\u1eb9p phim & su\u1ea5t chi\u1ebfu qu\u00e1 h\u1ea1n?';
                    text = en
                        ? 'Delete unbooked expired showtimes, close booked expired showtimes, and mark expired movies as Ended.'
                        : 'X\u00f3a su\u1ea5t chi\u1ebfu qu\u00e1 h\u1ea1n ch\u01b0a c\u00f3 v\u00e9, \u0111\u00f3ng su\u1ea5t \u0111\u00e3 c\u00f3 v\u00e9 v\u00e0 chuy\u1ec3n phim qu\u00e1 h\u1ea1n sang \u0110\u00e3 k\u1ebft th\u00fac.';
                    confirmText = en ? 'Clean Up' : 'D\u1ecdn d\u1eb9p';
                    confirmColor = '#f5b731';
                } else if (type === 'cleanup-history') {
                    title = en ? 'Clean up Admin history?' : 'D\u1ecdn d\u1eb9p l\u1ecbch s\u1eed Admin?';
                    text = en
                        ? 'Delete all ticket and combo orders placed by Admin accounts (test data). Customer and Staff orders will be kept.'
                        : 'X\u00f3a to\u00e0n b\u1ed9 \u0111\u01a1n v\u00e9 v\u00e0 combo do t\u00e0i kho\u1ea3n Admin \u0111\u1eb7t (d\u1eef li\u1ec7u test). \u0110\u01a1n c\u1ee7a kh\u00e1ch h\u00e0ng v\u00e0 nh\u00e2n vi\u00ean s\u1ebd \u0111\u01b0\u1ee3c gi\u1eef nguy\u00ean.';
                    confirmText = en ? 'Clean Up' : 'D\u1ecdn d\u1eb9p';
                    confirmColor = '#f5b731';
                }

                if (typeof Swal !== 'undefined') {
                    Swal.fire({
                        title: title,
                        text: text,
                        icon: 'warning',
                        showCancelButton: true,
                        confirmButtonColor: confirmColor,
                        cancelButtonColor: '#374151',
                        confirmButtonText: confirmText,
                        cancelButtonText: en ? 'Cancel' : 'H\u1ee7y b\u1ecf',
                        background: '#141824',
                        color: '#f9fafb'
                    }).then(function (result) {
                        if (result.isConfirmed) {
                            form.submit();
                        }
                    });
                } else if (window.confirm(title + '\n' + text)) {
                    form.submit();
                }
            });
        });
    }

    function setupRoomModal() {
        const modal = document.getElementById('svcRoomModal');
        const openAddBtn = document.getElementById('svcOpenAddRoomBtn');
        const closeBtn = document.getElementById('svcCloseRoomModalBtn');
        const cancelBtn = document.getElementById('svcCancelRoomModalBtn');
        if (!modal) return;

        const titleEl = document.getElementById('svcRoomModalTitle');
        const actionInput = document.getElementById('svcRoomAction');
        const idInput = document.getElementById('svcRoomId');
        const nameInput = document.getElementById('svcRoomName');
        const typeSelect = document.getElementById('svcRoomType');
        const rowsWrap = document.getElementById('svcRoomDimensionsWrap');
        const rowsInput = document.getElementById('svcRoomRows');
        const colsInput = document.getElementById('svcRoomCols');
        const editSeatsLink = document.getElementById('svcRoomEditSeatsLink');

        function openModal() {
            modal.classList.add('open');
        }
        function closeModal() {
            modal.classList.remove('open');
        }

        if (openAddBtn) {
            openAddBtn.addEventListener('click', function () {
                const en = isEn();
                if (titleEl) titleEl.textContent = en ? 'Add New Room' : 'Th\u00eam Ph\u00f2ng Chi\u1ebfu M\u1edbi';
                if (actionInput) actionInput.value = 'add';
                if (idInput) idInput.value = '';
                if (nameInput) nameInput.value = '';
                if (typeSelect) typeSelect.value = '2D';
                if (rowsWrap) rowsWrap.style.display = 'grid';
                if (rowsInput) { rowsInput.value = ''; rowsInput.required = true; }
                if (colsInput) { colsInput.value = ''; colsInput.required = true; }
                if (editSeatsLink) editSeatsLink.style.display = 'none';
                openModal();
            });
        }

        document.querySelectorAll('.svc-open-edit-room-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                const en = isEn();
                const rid = btn.getAttribute('data-room-id') || '';
                if (titleEl) titleEl.textContent = en ? 'Edit Room' : 'Ch\u1ec9nh S\u1eeda Ph\u00f2ng Chi\u1ebfu';
                if (actionInput) actionInput.value = 'edit';
                if (idInput) idInput.value = rid;
                if (nameInput) nameInput.value = btn.getAttribute('data-room-name') || '';
                if (typeSelect) typeSelect.value = btn.getAttribute('data-room-type') || '2D';
                if (rowsWrap) rowsWrap.style.display = 'none';
                if (rowsInput) rowsInput.required = false;
                if (colsInput) colsInput.required = false;
                if (editSeatsLink) {
                    editSeatsLink.href = ctx() + '/admin/room-seats?roomId=' + encodeURIComponent(rid);
                    editSeatsLink.style.display = rid ? 'inline-flex' : 'none';
                }
                openModal();
            });
        });

        if (closeBtn) closeBtn.addEventListener('click', closeModal);
        if (cancelBtn) cancelBtn.addEventListener('click', closeModal);
        modal.addEventListener('click', function (e) {
            if (e.target === modal) closeModal();
        });
    }

    function setupShowtimeFormToggle() {
        const btn = document.getElementById('svcToggleAddShowtimeBtn');
        const card = document.getElementById('svcAddShowtimeCard');
        if (!btn || !card) return;

        const STORAGE_KEY = 'svcAdminAddShowtimeOpen';

        function applyState(open) {
            const icon = btn.querySelector('i');
            const label = btn.querySelector('span');
            const en = isEn();

            card.style.display = open ? 'block' : 'none';
            btn.setAttribute('aria-expanded', open ? 'true' : 'false');

            if (open) {
                btn.classList.remove('svc-admin-btn-primary');
                btn.classList.add('svc-admin-btn-ghost');
                if (icon) icon.className = 'ti ti-x';
                if (label) {
                    label.setAttribute('data-i18n', 'admin.cancelAddBtn');
                    label.textContent = en ? 'Cancel Add' : 'H\u1ee7y Th\u00eam';
                }
            } else {
                btn.classList.remove('svc-admin-btn-ghost');
                btn.classList.add('svc-admin-btn-primary');
                if (icon) icon.className = 'ti ti-plus';
                if (label) {
                    label.setAttribute('data-i18n', 'admin.addShowtimeBtn');
                    label.textContent = en ? 'Add Showtime' : 'Th\u00eam Su\u1ea5t Chi\u1ebfu';
                }
            }
        }

        try {
            if (sessionStorage.getItem(STORAGE_KEY) === '1') {
                applyState(true);
            }
        } catch (e) {}

        btn.addEventListener('click', function () {
            const willOpen = card.style.display === 'none' || card.style.display === '';
            applyState(willOpen);
            try {
                sessionStorage.setItem(STORAGE_KEY, willOpen ? '1' : '0');
            } catch (e) {}
        });
    }

    function setupPosSeatMap() {
        const matrix = document.getElementById('svcPosSeatMatrix');
        if (!matrix) return;

        const seatsText = document.getElementById('svcPosSelectedSeatsText');
        const totalText = document.getElementById('svcPosSelectedTotalText');
        const totalBreakdown = document.getElementById('svcPosTotalBreakdown');
        const minPriceNote = document.getElementById('svcPosMinPriceNote');
        const hiddenWrap = document.getElementById('svcPosHiddenSeats');
        const submitBtn = document.getElementById('svcPosSubmitBtn');
        const alertBox = document.getElementById('svcPosSeatAlert');
        const alertText = document.getElementById('svcPosSeatAlertText');
        const audienceSelect = document.getElementById('svcPosAudienceSelect');
        const audienceInput = document.getElementById('svcPosAudienceInput');
        const comboGrid = document.getElementById('svcPosComboGrid');
        const comboDataInput = document.getElementById('svcPosComboData');
        const baseAdj = Number(matrix.getAttribute('data-base-adj') || 0);
        const MIN_TICKET_PRICE = 45000;
        const selected = new Map();
        const comboQty = new Map();

        function showAlert(msg) {
            if (!alertBox || !alertText) return;
            alertText.textContent = msg;
            alertBox.classList.add('visible');
        }

        function clearAlert() {
            if (!alertBox) return;
            alertBox.classList.remove('visible');
        }

        function getRowState(row) {
            const rowButtons = Array.from(matrix.querySelectorAll('.svc-seat-btn[data-row="' + row + '"]'));
            const maxCol = rowButtons.reduce(function (m, b) {
                return Math.max(m, Number(b.getAttribute('data-col') || 0));
            }, 0);
            const bookedCols = new Set();
            const selectedCols = [];
            rowButtons.forEach(function (b) {
                const col = Number(b.getAttribute('data-col') || 0);
                const id = b.getAttribute('data-seat-id');
                if (b.classList.contains('is-booked') || b.classList.contains('is-locked-other')) {
                    bookedCols.add(col);
                }
                if (selected.has(id)) {
                    selectedCols.push(col);
                }
            });
            selectedCols.sort(function (a, b) { return a - b; });
            return { maxCol: maxCol, bookedCols: bookedCols, selectedCols: selectedCols };
        }

        function validateProposedRow(row, candidateCol, isAdding) {
            const state = getRowState(row);
            const maxCol = state.maxCol;
            const bookedCols = state.bookedCols;
            const selectedCols = state.selectedCols;
            const en = isEn();

            const nextCols = isAdding
                ? selectedCols.concat([candidateCol]).sort(function (a, b) { return a - b; })
                : selectedCols.filter(function (c) { return c !== candidateCol; });

            if (!isAdding && selectedCols.length >= 3) {
                const minOld = selectedCols[0];
                const maxOld = selectedCols[selectedCols.length - 1];
                if (candidateCol > minOld && candidateCol < maxOld) {
                    return en
                        ? 'Please deselect seats from outer to inner (cannot deselect middle seat ' + row + candidateCol + ').'
                        : 'Vui l\u00f2ng h\u1ee7y gh\u1ebf l\u1ea7n l\u01b0\u1ee3t t\u1eeb ngo\u00e0i v\u00e0o trong (kh\u00f4ng h\u1ee7y gh\u1ebf \u1edf gi\u1eefa ' + row + candidateCol + ').';
                }
            }

            if (nextCols.length === 0) return null;

            const minCol = nextCols[0];
            const maxSelCol = nextCols[nextCols.length - 1];
            for (let c = minCol; c <= maxSelCol; c++) {
                if (nextCols.indexOf(c) === -1) {
                    return en
                        ? 'Please select adjacent seats on row ' + row + ' without leaving an empty seat in between.'
                        : 'Vui l\u00f2ng ch\u1ecdn gh\u1ebf li\u1ec1n k\u1ec1 tr\u00ean h\u00e0ng ' + row + ', kh\u00f4ng b\u1ecf tr\u1ed1ng gh\u1ebf \u1edf gi\u1eefa.';
                }
            }

            if (minCol === 2 && !bookedCols.has(1)) {
                return en
                    ? 'Cannot leave a single orphan seat at the edge (' + row + '1).'
                    : 'Kh\u00f4ng \u0111\u01b0\u1ee3c \u0111\u1ec3 tr\u1ed1ng 1 gh\u1ebf l\u1ebb ngo\u00e0i c\u00f9ng (' + row + '1).';
            }
            if (maxSelCol === maxCol - 1 && !bookedCols.has(maxCol)) {
                return en
                    ? 'Cannot leave a single orphan seat at the edge (' + row + maxCol + ').'
                    : 'Kh\u00f4ng \u0111\u01b0\u1ee3c \u0111\u1ec3 tr\u1ed1ng 1 gh\u1ebf l\u1ebb ngo\u00e0i c\u00f9ng (' + row + maxCol + ').';
            }
            if (minCol > 2 && bookedCols.has(minCol - 2) && !bookedCols.has(minCol - 1)) {
                return en
                    ? 'Cannot leave a single empty seat next to booked seats.'
                    : 'Kh\u00f4ng \u0111\u01b0\u1ee3c \u0111\u1ec3 tr\u1ed1ng 1 gh\u1ebf l\u1ebb \u1edf gi\u1eefa c\u00e1c gh\u1ebf \u0111\u00e3 \u0111\u1eb7t.';
            }
            if (maxSelCol <= maxCol - 2 && bookedCols.has(maxSelCol + 2) && !bookedCols.has(maxSelCol + 1)) {
                return en
                    ? 'Cannot leave a single empty seat next to booked seats.'
                    : 'Kh\u00f4ng \u0111\u01b0\u1ee3c \u0111\u1ec3 tr\u1ed1ng 1 gh\u1ebf l\u1ebb \u1edf gi\u1eefa c\u00e1c gh\u1ebf \u0111\u00e3 \u0111\u1eb7t.';
            }
            return null;
        }

        function syncSummary() {
            const items = [];
            let ticketTotal = 0;
            let minApplied = false;
            const audOpt = audienceSelect ? audienceSelect.options[audienceSelect.selectedIndex] : null;
            const audCode = audOpt ? audOpt.value : 'STANDARD';
            const audAdj = audOpt ? Number(audOpt.getAttribute('data-adj') || 0) : 0;
            if (audienceInput) audienceInput.value = audCode;
            if (hiddenWrap) hiddenWrap.innerHTML = '';

            selected.forEach(function (info, seatId) {
                items.push(info);
                const rawSeatPrice = info.basePrice + info.modifier + baseAdj + audAdj;
                const finalSeatPrice = Math.max(MIN_TICKET_PRICE, rawSeatPrice);
                if (rawSeatPrice < MIN_TICKET_PRICE) minApplied = true;
                ticketTotal += finalSeatPrice;
                if (hiddenWrap) {
                    const input = document.createElement('input');
                    input.type = 'hidden';
                    input.name = 'seatIds';
                    input.value = seatId;
                    hiddenWrap.appendChild(input);
                }
            });

            let comboTotal = 0;
            const comboEntries = [];
            if (comboGrid) {
                comboGrid.querySelectorAll('.svc-pos-combo-item').forEach(function (card) {
                    const cid = card.getAttribute('data-combo-id');
                    const cprice = Number(card.getAttribute('data-price') || 0);
                    const qty = comboQty.get(cid) || 0;
                    if (qty > 0) {
                        comboTotal += cprice * qty;
                        comboEntries.push(cid + ':' + qty);
                    }
                });
            }
            if (comboDataInput) comboDataInput.value = comboEntries.join(',');

            const grandTotal = ticketTotal + comboTotal;
            items.sort(function (a, b) {
                if (a.row !== b.row) return a.row.localeCompare(b.row);
                return a.col - b.col;
            });
            const labels = items.map(function (it) { return it.label; });
            if (seatsText) seatsText.textContent = labels.length ? labels.join(', ') : '--';
            if (totalText) totalText.textContent = Math.round(grandTotal).toLocaleString('en-US') + '\u0111';
            if (totalBreakdown) {
                if (comboTotal > 0 && selected.size > 0) {
                    totalBreakdown.textContent = '(' + Math.round(ticketTotal).toLocaleString('en-US') + '\u0111 + '
                        + Math.round(comboTotal).toLocaleString('en-US') + '\u0111 combo)';
                } else {
                    totalBreakdown.textContent = '';
                }
            }
            if (minPriceNote) minPriceNote.style.display = (selected.size > 0 && minApplied) ? 'block' : 'none';
            if (submitBtn) submitBtn.disabled = selected.size === 0;
        }

        if (audienceSelect) {
            audienceSelect.addEventListener('change', syncSummary);
        }

        if (comboGrid) {
            comboGrid.addEventListener('click', function (e) {
                const minusBtn = e.target.closest('.svc-combo-minus');
                const plusBtn = e.target.closest('.svc-combo-plus');
                if (!minusBtn && !plusBtn) return;
                const card = e.target.closest('.svc-pos-combo-item');
                if (!card) return;
                const cid = card.getAttribute('data-combo-id');
                const qtyEl = card.querySelector('.svc-combo-qty');
                let qty = comboQty.get(cid) || 0;
                if (plusBtn && qty < 8) qty++;
                if (minusBtn && qty > 0) qty--;
                comboQty.set(cid, qty);
                if (qtyEl) qtyEl.textContent = String(qty);
                card.classList.toggle('has-qty', qty > 0);
                syncSummary();
            });
        }

        matrix.addEventListener('click', function (e) {
            const btn = e.target.closest('.svc-seat-btn');
            if (!btn || btn.disabled) return;

            const seatId = btn.getAttribute('data-seat-id');
            const row = btn.getAttribute('data-row') || '';
            const col = Number(btn.getAttribute('data-col') || 0);
            const label = btn.getAttribute('data-label') || '';
            const basePrice = Number(btn.getAttribute('data-base-price') || 0);
            const modifier = Number(btn.getAttribute('data-modifier') || 0);
            const isAdding = !selected.has(seatId);

            if (isAdding && selected.size >= 10) {
                showAlert(isEn()
                    ? 'Maximum 10 seats per counter transaction.'
                    : 'T\u1ed1i \u0111a 10 gh\u1ebf cho m\u1ed7i giao d\u1ecbch t\u1ea1i qu\u1ea7y.');
                return;
            }

            const err = validateProposedRow(row, col, isAdding);
            if (err) {
                showAlert(err);
                return;
            }

            if (isAdding) {
                selected.set(seatId, { row: row, col: col, label: label, basePrice: basePrice, modifier: modifier });
                btn.classList.add('is-selected');
            } else {
                selected.delete(seatId);
                btn.classList.remove('is-selected');
            }
            clearAlert();
            syncSummary();
        });

        const checkoutForm = document.getElementById('svcPosCheckoutForm');
        const qrModal = document.getElementById('svcPosQrModal');
        if (checkoutForm && qrModal) {
            const qrCloseBtn = document.getElementById('svcPosQrCloseBtn');
            const qrCancelBtn = document.getElementById('svcPosQrCancelBtn');
            const qrConfirmBtn = document.getElementById('svcPosQrConfirmBtn');
            const qrSeatsEl = document.getElementById('svcPosQrSeats');
            const qrTableBody = document.getElementById('svcPosQrTableBody');
            const qrImg = document.getElementById('svcPosQrImg');
            const qrBadgeLogo = document.getElementById('svcPosQrBadgeLogo');
            const qrBadgeName = document.getElementById('svcPosQrBadgeName');
            const qrCountdown = document.getElementById('svcPosQrCountdown');
            const qrAmountEl = document.getElementById('svcPosQrAmount');
            const qrNoteEl = document.getElementById('svcPosQrNote');
            const qrChannelBtns = Array.from(qrModal.querySelectorAll('.svc-pos-qr-ch-btn'));

            let qrConfirmed = false;
            let activeChannel = 'VietQR';
            let countdownTimer = null;
            let currentGrandTotal = 0;

            function stopQrTimer() {
                if (countdownTimer) {
                    clearInterval(countdownTimer);
                    countdownTimer = null;
                }
            }

            function startQrTimer() {
                stopQrTimer();
                let secs = 600;
                function renderTick() {
                    const m = String(Math.floor(secs / 60)).padStart(2, '0');
                    const s = String(secs % 60).padStart(2, '0');
                    if (qrCountdown) qrCountdown.textContent = m + ':' + s;
                }
                renderTick();
                countdownTimer = setInterval(function () {
                    if (secs > 0) {
                        secs--;
                        renderTick();
                    } else {
                        stopQrTimer();
                    }
                }, 1000);
            }

            function refreshQrCodeImage() {
                const showtimeId = qrModal.getAttribute('data-showtime-id') || 'POS';
                const note = 'SVC POS ' + showtimeId + ' [' + activeChannel + ']';
                if (qrNoteEl) qrNoteEl.textContent = note;
                if (qrImg) {
                    const payload = 'SVC|' + activeChannel + '|POS' + showtimeId + '|' + Math.round(currentGrandTotal);
                    qrImg.src = 'https://api.qrserver.com/v1/create-qr-code/?size=220x220&data=' + encodeURIComponent(payload);
                }
            }

            function openQrModal() {
                const audOpt = audienceSelect ? audienceSelect.options[audienceSelect.selectedIndex] : null;
                const audAdj = audOpt ? Number(audOpt.getAttribute('data-adj') || 0) : 0;
                const seatList = [];
                let ticketTotal = 0;
                selected.forEach(function (info) {
                    seatList.push(info);
                    const rawSeat = info.basePrice + info.modifier + baseAdj + audAdj;
                    ticketTotal += Math.max(MIN_TICKET_PRICE, rawSeat);
                });
                seatList.sort(function (a, b) {
                    if (a.row !== b.row) return a.row.localeCompare(b.row);
                    return a.col - b.col;
                });
                const seatLabels = seatList.map(function (it) { return it.label; }).join(', ');
                if (qrSeatsEl) qrSeatsEl.textContent = seatLabels || '--';

                let html = '';
                const seatPrefix = isEn() ? 'Seats' : 'Gh\u1ebf';
                html += '<tr>'
                    + '<td>' + seatPrefix + ' (' + seatLabels + ')</td>'
                    + '<td class="svc-col-center">' + seatList.length + '</td>'
                    + '<td class="svc-col-right" style="color: var(--svc-gold); font-weight: 700;">'
                    + Math.round(ticketTotal).toLocaleString('en-US') + '\u0111</td>'
                    + '</tr>';

                let comboTotal = 0;
                if (comboGrid) {
                    comboGrid.querySelectorAll('.svc-pos-combo-item').forEach(function (card) {
                        const cid = card.getAttribute('data-combo-id');
                        const qty = comboQty.get(cid) || 0;
                        if (qty > 0) {
                            const cprice = Number(card.getAttribute('data-price') || 0);
                            const sub = cprice * qty;
                            comboTotal += sub;
                            const cname = isEn()
                                ? (card.getAttribute('data-combo-name-en') || card.getAttribute('data-combo-name') || 'Combo')
                                : (card.getAttribute('data-combo-name') || 'Combo');
                            const div = document.createElement('div');
                            div.textContent = cname;
                            html += '<tr>'
                                + '<td>' + (isEn() ? 'Combo: ' : 'B\u1eafp n\u01b0\u1edbc: ') + div.innerHTML + ' x' + qty + '</td>'
                                + '<td class="svc-col-center">' + qty + '</td>'
                                + '<td class="svc-col-right" style="color: var(--svc-gold); font-weight: 700;">'
                                + Math.round(sub).toLocaleString('en-US') + '\u0111</td>'
                                + '</tr>';
                        }
                    });
                }

                currentGrandTotal = ticketTotal + comboTotal;
                if (qrTableBody) qrTableBody.innerHTML = html;
                if (qrAmountEl) qrAmountEl.textContent = Math.round(currentGrandTotal).toLocaleString('en-US') + '\u0111';

                refreshQrCodeImage();
                startQrTimer();
                qrModal.classList.add('open');
            }

            function closeQrModal() {
                stopQrTimer();
                qrModal.classList.remove('open');
            }

            qrChannelBtns.forEach(function (chBtn) {
                chBtn.addEventListener('click', function () {
                    qrChannelBtns.forEach(function (b) { b.classList.remove('active'); });
                    chBtn.classList.add('active');
                    activeChannel = chBtn.getAttribute('data-channel') || 'VietQR';
                    const logo = chBtn.getAttribute('data-logo') || '';
                    if (qrBadgeLogo && logo) qrBadgeLogo.src = logo;
                    if (qrBadgeName) qrBadgeName.textContent = activeChannel;
                    refreshQrCodeImage();
                });
            });

            checkoutForm.addEventListener('submit', function (e) {
                const checkedPm = checkoutForm.querySelector('input[name="paymentMethod"]:checked');
                const pmVal = checkedPm ? checkedPm.value : 'COUNTER_CASH';
                if (pmVal === 'COUNTER_QR' && !qrConfirmed) {
                    e.preventDefault();
                    e.stopImmediatePropagation();
                    openQrModal();
                }
            });

            if (qrConfirmBtn) {
                qrConfirmBtn.addEventListener('click', function () {
                    qrConfirmed = true;
                    closeQrModal();
                    HTMLFormElement.prototype.submit.call(checkoutForm);
                });
            }

            if (qrCloseBtn) qrCloseBtn.addEventListener('click', closeQrModal);
            if (qrCancelBtn) qrCancelBtn.addEventListener('click', closeQrModal);
            qrModal.addEventListener('click', function (e) {
                if (e.target === qrModal) closeQrModal();
            });
        }
    }

    function setupRoomSeatEditor() {
        const matrix = document.getElementById('svcRoomSeatMatrix');
        if (!matrix) return;

        const hiddenInputs = document.getElementById('svcRoomSeatHiddenInputs');
        const selectedText = document.getElementById('svcAdminSelectedSeatsText');
        const clearBtn = document.getElementById('svcClearSeatSelectionBtn');
        const actionBtns = document.querySelectorAll('.svc-seat-action-btn');
        const selected = new Map();
        let isDragging = false;
        let dragShouldSelect = true;

        function setSeatSelected(seatBtn, selectState) {
            if (!seatBtn) return;
            const sid = seatBtn.getAttribute('data-seat-id');
            const lbl = seatBtn.getAttribute('data-label');
            if (!sid) return;
            if (selectState) {
                selected.set(sid, lbl);
                seatBtn.classList.add('is-selected');
            } else {
                selected.delete(sid);
                seatBtn.classList.remove('is-selected');
            }
        }

        function syncSelection() {
            if (hiddenInputs) hiddenInputs.innerHTML = '';
            const labels = [];
            selected.forEach(function (label, seatId) {
                labels.push(label);
                if (hiddenInputs) {
                    const inp = document.createElement('input');
                    inp.type = 'hidden';
                    inp.name = 'seatIds';
                    inp.value = seatId;
                    hiddenInputs.appendChild(inp);
                }
            });
            if (selectedText) {
                selectedText.textContent = labels.length
                    ? labels.join(', ') + ' (' + labels.length + ')'
                    : '--';
            }
            const empty = selected.size === 0;
            if (clearBtn) clearBtn.disabled = empty;
            actionBtns.forEach(function (b) { b.disabled = empty; });
        }

        matrix.addEventListener('mousedown', function (e) {
            const seatBtn = e.target.closest('.svc-admin-seat-btn');
            if (!seatBtn) return;
            e.preventDefault();
            const sid = seatBtn.getAttribute('data-seat-id');
            isDragging = true;
            dragShouldSelect = !selected.has(sid);
            setSeatSelected(seatBtn, dragShouldSelect);
            syncSelection();
        });

        matrix.addEventListener('mouseover', function (e) {
            if (!isDragging) return;
            const seatBtn = e.target.closest('.svc-admin-seat-btn');
            if (!seatBtn) return;
            setSeatSelected(seatBtn, dragShouldSelect);
            syncSelection();
        });

        document.addEventListener('mouseup', function () {
            isDragging = false;
        });

        matrix.addEventListener('click', function (e) {
            const rowBtn = e.target.closest('.svc-row-select-btn');
            if (rowBtn) {
                const rowKey = rowBtn.getAttribute('data-row');
                const rowSeats = matrix.querySelectorAll('.svc-admin-seat-btn[data-row="' + rowKey + '"]');
                let allSelected = rowSeats.length > 0;
                rowSeats.forEach(function (sBtn) {
                    if (!selected.has(sBtn.getAttribute('data-seat-id'))) allSelected = false;
                });
                rowSeats.forEach(function (sBtn) {
                    setSeatSelected(sBtn, !allSelected);
                });
                syncSelection();
            }
        });

        if (clearBtn) {
            clearBtn.addEventListener('click', function () {
                selected.clear();
                matrix.querySelectorAll('.svc-admin-seat-btn.is-selected').forEach(function (b) {
                    b.classList.remove('is-selected');
                });
                syncSelection();
            });
        }
    }

    function setupStaffQrScanner() {
        const openBtn = document.getElementById('svcOpenQrScannerBtn');
        const modal = document.getElementById('svcQrScannerModal');
        const closeBtn = document.getElementById('svcCloseQrScannerBtn');
        const cancelBtn = document.getElementById('svcCancelQrScannerBtn');
        const startCamBtn = document.getElementById('svcStartQrCameraBtn');
        const fileInput = document.getElementById('svcQrFileInput');
        const previewImg = document.getElementById('svcQrPreviewImg');
        const readerEl = document.getElementById('svcQrReader');
        const statusEl = document.getElementById('svcQrScannerStatus');
        const codeInput = document.getElementById('svcCheckinCodeInput');
        const form = document.getElementById('svcCheckinForm');
        if (!openBtn || !modal) return;

        let qrScanner = null;

        function extractCode(raw) {
            return String(raw || '').trim().toUpperCase().replace(/^(?:#|SVC-TICKET-|SVC-COMBO-)+/i, '');
        }

        async function stopScanner() {
            if (qrScanner) {
                try {
                    await qrScanner.stop();
                } catch (err) {}
                try {
                    qrScanner.clear();
                } catch (err) {}
                qrScanner = null;
            }
            if (readerEl) readerEl.style.display = 'none';
        }

        async function closeModal() {
            await stopScanner();
            modal.classList.remove('open');
        }

        function handleDecoded(decodedText) {
            const cleaned = extractCode(decodedText);
            if (!cleaned) return;
            if (codeInput) codeInput.value = cleaned;
            closeModal().then(function () {
                if (form) form.submit();
            });
        }

        openBtn.addEventListener('click', function () {
            if (previewImg) {
                const defSrc = previewImg.getAttribute('data-default-src');
                if (defSrc) previewImg.src = defSrc;
            }
            if (readerEl) readerEl.style.display = 'none';
            if (statusEl) statusEl.textContent = '';
            modal.classList.add('open');
        });

        if (startCamBtn) {
            startCamBtn.addEventListener('click', async function () {
                if (typeof Html5Qrcode === 'undefined') {
                    if (statusEl) statusEl.textContent = isEn() ? 'QR scanner library unavailable.' : 'Kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c th\u01b0 vi\u1ec7n qu\u00e9t QR.';
                    return;
                }
                await stopScanner();
                if (readerEl) readerEl.style.display = 'block';
                qrScanner = new Html5Qrcode('svcQrReader');
                if (statusEl) statusEl.textContent = isEn() ? 'Starting camera...' : '\u0110ang m\u1edf camera...';
                try {
                    await qrScanner.start(
                        { facingMode: 'environment' },
                        { fps: 10, qrbox: { width: 220, height: 220 } },
                        handleDecoded,
                        function () {}
                    );
                    if (statusEl) statusEl.textContent = isEn() ? 'Point camera at ticket/combo QR code.' : '\u0110\u01b0a m\u00e3 QR tr\u00ean v\u00e9 v\u00e0o khung h\u00ecnh.';
                } catch (err) {
                    if (readerEl) readerEl.style.display = 'none';
                    if (statusEl) {
                        statusEl.textContent = isEn()
                            ? 'Camera unavailable. Please choose a QR image file.'
                            : 'Kh\u00f4ng m\u1edf \u0111\u01b0\u1ee3c camera. Vui l\u00f2ng ch\u1ecdn \u1ea3nh QR t\u1eeb m\u00e1y.';
                    }
                }
            });
        }

        if (fileInput) {
            fileInput.addEventListener('change', async function () {
                const file = fileInput.files && fileInput.files[0];
                if (!file) return;
                if (previewImg) {
                    previewImg.src = URL.createObjectURL(file);
                }
                if (typeof Html5Qrcode === 'undefined') return;
                await stopScanner();
                const fileScanner = new Html5Qrcode('svcQrReader');
                try {
                    const result = await fileScanner.scanFile(file, false);
                    handleDecoded(result);
                } catch (err) {
                    if (statusEl) {
                        statusEl.textContent = isEn() ? 'No valid QR code found in image.' : 'Kh\u00f4ng t\u00ecm th\u1ea5y m\u00e3 QR h\u1ee3p l\u1ec7 trong \u1ea3nh.';
                    }
                } finally {
                    fileInput.value = '';
                }
            });
        }

        if (closeBtn) closeBtn.addEventListener('click', closeModal);
        if (cancelBtn) cancelBtn.addEventListener('click', closeModal);
        modal.addEventListener('click', function (e) {
            if (e.target === modal) closeModal();
        });
    }

    function defaultPreviewImg() {
        return ctx() + '/assets/images/svc-logo.jpg';
    }

    function createImageUrlPreview(inputEl, imgEl, statusEl) {
        const YT_HOST_REGEX = /^https?:\/\/(www\.|m\.)?(youtube\.com|youtu\.be)(\/.*)?$/i;
        let valid = true;

        function refresh() {
            if (!inputEl || !imgEl || !statusEl) return;
            const en = isEn();
            const urlVal = inputEl.value.trim();
            statusEl.classList.remove('is-ok', 'is-err');

            if (!urlVal) {
                valid = true;
                imgEl.onload = null;
                imgEl.onerror = null;
                imgEl.src = defaultPreviewImg();
                statusEl.textContent = en ? 'Default image' : '\u1ea2nh m\u1eb7c \u0111\u1ecbnh';
                return;
            }
            if (YT_HOST_REGEX.test(urlVal)) {
                valid = false;
                imgEl.onload = null;
                imgEl.onerror = null;
                imgEl.src = defaultPreviewImg();
                statusEl.textContent = en
                    ? 'YouTube links are not image files'
                    : 'Link YouTube kh\u00f4ng ph\u1ea3i link \u1ea3nh';
                statusEl.classList.add('is-err');
                return;
            }
            if (!/^https?:\/\/.+/i.test(urlVal)) {
                valid = false;
                imgEl.onload = null;
                imgEl.onerror = null;
                imgEl.src = defaultPreviewImg();
                statusEl.textContent = en
                    ? 'URL must start with http:// or https://'
                    : 'URL ph\u1ea3i b\u1eaft \u0111\u1ea7u b\u1eb1ng http:// ho\u1eb7c https://';
                statusEl.classList.add('is-err');
                return;
            }

            valid = false;
            statusEl.textContent = en ? 'Checking image...' : '\u0110ang ki\u1ec3m tra \u1ea3nh...';
            imgEl.onload = function () {
                valid = true;
                statusEl.textContent = en ? 'Valid image' : '\u1ea2nh h\u1ee3p l\u1ec7';
                statusEl.classList.remove('is-err');
                statusEl.classList.add('is-ok');
            };
            imgEl.onerror = function () {
                valid = false;
                imgEl.onerror = null;
                imgEl.src = defaultPreviewImg();
                statusEl.textContent = en
                    ? 'Could not load image from this URL (use direct image link)'
                    : 'Kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c \u1ea3nh t\u1eeb URL n\u00e0y (h\u00e3y d\u00f9ng link \u1ea3nh tr\u1ef1c ti\u1ebfp)';
                statusEl.classList.remove('is-ok');
                statusEl.classList.add('is-err');
            };
            imgEl.src = urlVal;
        }

        if (inputEl) {
            inputEl.addEventListener('input', refresh);
            refresh();
        }
        return {
            refresh: refresh,
            isValid: function () { return valid; }
        };
    }

    function setupMovieForm() {
        const form = document.getElementById('svcMovieForm');
        if (!form) return;

        const durationInput = document.getElementById('svcMovieDuration');
        const releaseInput = document.getElementById('svcMovieReleaseDate');
        const endInput = document.getElementById('svcMovieEndDate');
        const posterInput = document.getElementById('svcMoviePosterUrl');
        const trailerInput = document.getElementById('svcMovieTrailerUrl');
        const trailerErr = document.getElementById('svcTrailerError');
        const posterPreview = createImageUrlPreview(
            posterInput,
            document.getElementById('svcPosterPreviewImg'),
            document.getElementById('svcPosterPreviewStatus')
        );
        const clientAlert = document.getElementById('svcMovieClientAlert');
        const clientAlertText = document.getElementById('svcMovieClientAlertText');
        const enableEnCheck = document.getElementById('svcEnableEnCheck');
        const enTabBtn = document.getElementById('svcEnTabBtn');
        const genreVi = document.getElementById('svcGenreViSelect');
        const genreEn = document.getElementById('svcGenreEnSelect');

        const YT_REGEX = /^https?:\/\/(www\.|m\.)?(youtube\.com\/(watch\?v=[\w-]{11}.*|embed\/[\w-]{11}.*|shorts\/[\w-]{11}.*)|youtu\.be\/[\w-]{11}.*)$/i;

        function showFormError(msg) {
            if (clientAlert && clientAlertText) {
                clientAlertText.textContent = msg;
                clientAlert.style.display = 'flex';
                clientAlert.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        }

        function hideFormError() {
            if (clientAlert) clientAlert.style.display = 'none';
        }

        if (durationInput) {
            durationInput.addEventListener('keydown', function (e) {
                if (e.key === '-' || e.key === '+' || e.key === 'e' || e.key === 'E') {
                    e.preventDefault();
                }
            });
            durationInput.addEventListener('wheel', function (e) {
                e.preventDefault();
                let val = parseInt(durationInput.value || '120', 10);
                if (isNaN(val)) val = 120;
                val += e.deltaY < 0 ? 1 : -1;
                if (val < 1) val = 1;
                if (val > 1440) val = 1440;
                durationInput.value = val;
            }, { passive: false });
            durationInput.addEventListener('blur', function () {
                let val = parseInt(durationInput.value || '0', 10);
                if (isNaN(val) || val < 1) val = 1;
                if (val > 1440) val = 1440;
                durationInput.value = val;
            });
        }

        if (trailerInput && trailerErr) {
            trailerInput.addEventListener('input', function () {
                const val = trailerInput.value.trim();
                if (!val || YT_REGEX.test(val)) {
                    trailerErr.style.display = 'none';
                    trailerErr.textContent = '';
                } else {
                    trailerErr.textContent = isEn()
                        ? 'Only YouTube links are accepted (youtube.com/watch?v=... or youtu.be/...).'
                        : 'Ch\u1ec9 ch\u1ea5p nh\u1eadn link YouTube (youtube.com/watch?v=... ho\u1eb7c youtu.be/...).';
                    trailerErr.style.display = 'block';
                }
            });
        }

        document.querySelectorAll('.svc-lang-tab').forEach(function (tab) {
            tab.addEventListener('click', function () {
                const lang = tab.getAttribute('data-lang-tab');
                document.querySelectorAll('.svc-lang-tab').forEach(function (t) {
                    t.classList.toggle('active', t.getAttribute('data-lang-tab') === lang);
                });
                document.querySelectorAll('.svc-lang-panel').forEach(function (p) {
                    p.classList.toggle('active', p.getAttribute('data-lang-panel') === lang);
                });
            });
        });

        if (enableEnCheck && enTabBtn) {
            function syncEnTab() {
                enTabBtn.style.opacity = enableEnCheck.checked ? '1' : '0.45';
            }
            syncEnTab();
            enableEnCheck.addEventListener('change', syncEnTab);
        }

        if (genreVi && genreEn) {
            genreVi.addEventListener('change', function () {
                const opt = genreVi.options[genreVi.selectedIndex];
                const enVal = opt ? opt.getAttribute('data-en') : '';
                if (enVal) genreEn.value = enVal;
            });
            genreEn.addEventListener('change', function () {
                const opt = genreEn.options[genreEn.selectedIndex];
                const viVal = opt ? opt.getAttribute('data-vi') : '';
                if (viVal) genreVi.value = viVal;
            });
        }

        form.addEventListener('submit', function (e) {
            hideFormError();
            const en = isEn();
            const dur = parseInt(durationInput ? durationInput.value : '0', 10);
            if (isNaN(dur) || dur < 1 || dur > 1440) {
                e.preventDefault();
                showFormError(en
                    ? 'Duration must be between 1 and 1440 minutes (max 24 hours).'
                    : 'Th\u1eddi l\u01b0\u1ee3ng phim ph\u1ea3i t\u1eeb 1 \u0111\u1ebfn 1440 ph\u00fat (t\u1ed1i \u0111a 24 gi\u1edd).');
                return;
            }
            if (!releaseInput || !releaseInput.value) {
                e.preventDefault();
                showFormError(en ? 'Please select a release date.' : 'Vui l\u00f2ng ch\u1ecdn ng\u00e0y kh\u1edfi chi\u1ebfu.');
                return;
            }
            if (endInput && endInput.value && endInput.value < releaseInput.value) {
                e.preventDefault();
                showFormError(en
                    ? 'End date must be on or after the release date.'
                    : 'Ng\u00e0y k\u1ebft th\u00fac ph\u1ea3i sau ho\u1eb7c b\u1eb1ng ng\u00e0y kh\u1edfi chi\u1ebfu.');
                return;
            }
            if (posterInput && posterInput.value.trim() && !posterPreview.isValid()) {
                e.preventDefault();
                showFormError(en
                    ? 'Poster URL is not a valid loadable image. Please copy the direct image address.'
                    : 'Poster URL kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c \u1ea3nh. Vui l\u00f2ng sao ch\u00e9p \u0111\u1ecba ch\u1ec9 h\u00ecnh \u1ea3nh tr\u1ef1c ti\u1ebfp.');
                return;
            }
            if (trailerInput && trailerInput.value.trim() && !YT_REGEX.test(trailerInput.value.trim())) {
                e.preventDefault();
                showFormError(en
                    ? 'Invalid Trailer URL: only YouTube links are accepted.'
                    : 'Trailer URL kh\u00f4ng h\u1ee3p l\u1ec7: ch\u1ec9 ch\u1ea5p nh\u1eadn link YouTube.');
                return;
            }
            const titleVi = document.getElementById('svcTitleVi');
            if (!titleVi || !titleVi.value.trim()) {
                e.preventDefault();
                showFormError(en
                    ? 'Please enter the movie title (Vietnamese).'
                    : 'Vui l\u00f2ng nh\u1eadp t\u00ean phim (Ti\u1ebfng Vi\u1ec7t).');
            }
        });

        // Actor CRUD + Movie Cast attachment
        const actorSelect = document.getElementById('svcActorSelect');
        const roleInput = document.getElementById('svcActorRoleInput');
        const attachBtn = document.getElementById('svcAttachActorBtn');
        const castList = document.getElementById('svcMovieCastList');
        const newActorBtn = document.getElementById('svcNewActorBtn');
        const editActorBtn = document.getElementById('svcEditActorBtn');
        const deleteActorBtn = document.getElementById('svcDeleteActorBtn');

        const actorModal = document.getElementById('svcActorModal');
        const actorModalTitle = document.getElementById('svcActorModalTitle');
        const actorModalAction = document.getElementById('svcActorModalAction');
        const actorModalId = document.getElementById('svcActorModalId');
        const actorModalName = document.getElementById('svcActorModalName');
        const actorModalAvatar = document.getElementById('svcActorModalAvatar');
        const actorModalError = document.getElementById('svcActorModalError');
        const actorPreviewImg = document.getElementById('svcActorPreviewImg');
        const actorPreviewName = document.getElementById('svcActorPreviewName');
        const actorPreviewStatus = document.getElementById('svcActorPreviewStatus');
        const closeActorModalBtn = document.getElementById('svcCloseActorModalBtn');
        const cancelActorModalBtn = document.getElementById('svcCancelActorModalBtn');
        const saveActorModalBtn = document.getElementById('svcSaveActorModalBtn');
        const YT_HOST_REGEX = /^https?:\/\/(www\.|m\.)?(youtube\.com|youtu\.be)(\/.*)?$/i;

        function defaultAvatar() {
            return ctx() + '/assets/images/svc-logo.jpg';
        }

        function updateActorPreview() {
            const en = isEn();
            const nameVal = actorModalName ? actorModalName.value.trim() : '';
            const urlVal = actorModalAvatar ? actorModalAvatar.value.trim() : '';

            if (actorPreviewName) {
                actorPreviewName.textContent = nameVal || (en ? 'Actor Name' : 'T\u00ean di\u1ec5n vi\u00ean');
            }
            if (!actorPreviewImg || !actorPreviewStatus) return;

            actorPreviewStatus.classList.remove('is-ok', 'is-err');
            if (!urlVal) {
                actorPreviewImg.src = defaultAvatar();
                actorPreviewStatus.textContent = en ? 'Default avatar' : '\u1ea2nh m\u1eb7c \u0111\u1ecbnh';
                return;
            }
            if (YT_HOST_REGEX.test(urlVal)) {
                actorPreviewImg.src = defaultAvatar();
                actorPreviewStatus.textContent = en
                    ? 'YouTube links are not allowed'
                    : 'Kh\u00f4ng d\u00f9ng link YouTube cho \u1ea3nh';
                actorPreviewStatus.classList.add('is-err');
                return;
            }
            if (!/^https?:\/\/.+/i.test(urlVal)) {
                actorPreviewImg.src = defaultAvatar();
                actorPreviewStatus.textContent = en
                    ? 'URL must start with http:// or https://'
                    : 'URL ph\u1ea3i b\u1eaft \u0111\u1ea7u b\u1eb1ng http:// ho\u1eb7c https://';
                actorPreviewStatus.classList.add('is-err');
                return;
            }

            actorPreviewStatus.textContent = en ? 'Loading preview...' : '\u0110ang t\u1ea3i \u1ea3nh...';
            actorPreviewImg.onload = function () {
                actorPreviewStatus.textContent = en ? 'Valid image' : '\u1ea2nh h\u1ee3p l\u1ec7';
                actorPreviewStatus.classList.remove('is-err');
                actorPreviewStatus.classList.add('is-ok');
            };
            actorPreviewImg.onerror = function () {
                actorPreviewImg.onerror = null;
                actorPreviewImg.src = defaultAvatar();
                actorPreviewStatus.textContent = en
                    ? 'Could not load image from URL'
                    : 'Kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c \u1ea3nh t\u1eeb URL n\u00e0y';
                actorPreviewStatus.classList.remove('is-ok');
                actorPreviewStatus.classList.add('is-err');
            };
            actorPreviewImg.src = urlVal;
        }

        if (actorModalName) actorModalName.addEventListener('input', updateActorPreview);
        if (actorModalAvatar) actorModalAvatar.addEventListener('input', updateActorPreview);

        function refreshActorSelect(actors, selectedId) {
            if (!actorSelect) return;
            actorSelect.innerHTML = '';
            actors.forEach(function (a) {
                const opt = document.createElement('option');
                opt.value = a.actorId;
                opt.textContent = a.actorName;
                opt.setAttribute('data-name', a.actorName);
                opt.setAttribute('data-avatar', a.avatarUrl || '');
                if (String(a.actorId) === String(selectedId)) opt.selected = true;
                actorSelect.appendChild(opt);
            });
        }

        function syncExistingCastChip(actorId, actorName, avatarUrl) {
            if (!castList) return;
            const chip = castList.querySelector('.svc-cast-chip[data-actor-id="' + actorId + '"]');
            if (!chip) return;
            const strong = chip.querySelector('strong');
            const img = chip.querySelector('img');
            if (strong) strong.textContent = actorName;
            if (img) img.src = avatarUrl || defaultAvatar();
        }

        if (castList) {
            castList.addEventListener('click', function (e) {
                const rm = e.target.closest('.svc-cast-chip-remove');
                if (rm) {
                    const chip = rm.closest('.svc-cast-chip');
                    if (chip) chip.remove();
                }
            });
        }

        if (attachBtn && actorSelect && castList) {
            attachBtn.addEventListener('click', function () {
                const opt = actorSelect.options[actorSelect.selectedIndex];
                if (!opt) return;
                const actorId = opt.value;
                if (castList.querySelector('.svc-cast-chip[data-actor-id="' + actorId + '"]')) {
                    return;
                }
                const actorName = opt.getAttribute('data-name') || opt.textContent;
                const avatar = opt.getAttribute('data-avatar') || defaultAvatar();
                const role = roleInput ? roleInput.value.trim() : '';

                const chip = document.createElement('div');
                chip.className = 'svc-cast-chip';
                chip.setAttribute('data-actor-id', actorId);
                chip.innerHTML =
                    '<input type="hidden" name="castActorIds" value="' + actorId + '">' +
                    '<img class="svc-cast-chip-avatar" src="' + avatar + '" alt="">' +
                    '<div class="svc-cast-chip-info"><strong></strong><input type="text" name="castRoleNames" value=""></div>' +
                    '<button type="button" class="svc-cast-chip-remove"><i class="ti ti-x"></i></button>';
                chip.querySelector('strong').textContent = actorName;
                chip.querySelector('input[name="castRoleNames"]').value = role;
                castList.appendChild(chip);
                if (roleInput) roleInput.value = '';
            });
        }

        function openActorModal(mode) {
            if (!actorModal) return;
            const en = isEn();
            if (actorModalError) {
                actorModalError.style.display = 'none';
                actorModalError.textContent = '';
            }
            if (mode === 'edit' && actorSelect && actorSelect.options.length) {
                const opt = actorSelect.options[actorSelect.selectedIndex];
                actorModalAction.value = 'edit';
                actorModalId.value = opt.value;
                actorModalName.value = opt.getAttribute('data-name') || opt.textContent;
                actorModalAvatar.value = opt.getAttribute('data-avatar') || '';
                if (actorModalTitle) actorModalTitle.textContent = en ? 'Edit Actor' : 'Ch\u1ec9nh S\u1eeda Di\u1ec5n Vi\u00ean';
            } else {
                actorModalAction.value = 'add';
                actorModalId.value = '';
                actorModalName.value = '';
                actorModalAvatar.value = '';
                if (actorModalTitle) actorModalTitle.textContent = en ? 'Add New Actor' : 'Th\u00eam Di\u1ec5n Vi\u00ean M\u1edbi';
            }
            actorModal.classList.add('open');
            actorModal.setAttribute('aria-hidden', 'false');
            updateActorPreview();
        }

        function closeActorModal() {
            if (actorModal) {
                actorModal.classList.remove('open');
                actorModal.setAttribute('aria-hidden', 'true');
            }
        }

        if (newActorBtn) newActorBtn.addEventListener('click', function () { openActorModal('add'); });
        if (editActorBtn) editActorBtn.addEventListener('click', function () { openActorModal('edit'); });
        if (closeActorModalBtn) closeActorModalBtn.addEventListener('click', closeActorModal);
        if (cancelActorModalBtn) cancelActorModalBtn.addEventListener('click', closeActorModal);

        if (saveActorModalBtn) {
            saveActorModalBtn.addEventListener('click', async function () {
                const en = isEn();
                const nameVal = actorModalName.value.trim();
                const urlVal = actorModalAvatar.value.trim();
                if (!nameVal) {
                    if (actorModalError) {
                        actorModalError.textContent = en ? 'Please enter actor name.' : 'Vui l\u00f2ng nh\u1eadp t\u00ean di\u1ec5n vi\u00ean.';
                        actorModalError.style.display = 'block';
                    }
                    return;
                }
                if (urlVal && !/^https?:\/\/.+/i.test(urlVal)) {
                    if (actorModalError) {
                        actorModalError.textContent = en ? 'Avatar URL must start with http:// or https://.' : 'Avatar URL ph\u1ea3i b\u1eaft \u0111\u1ea7u b\u1eb1ng http:// ho\u1eb7c https://.';
                        actorModalError.style.display = 'block';
                    }
                    return;
                }
                if (urlVal && YT_HOST_REGEX.test(urlVal)) {
                    if (actorModalError) {
                        actorModalError.textContent = en
                            ? 'Avatar URL cannot be a YouTube link \u2014 please enter a valid image URL.'
                            : 'Avatar URL kh\u00f4ng \u0111\u01b0\u1ee3c l\u00e0 link YouTube \u2014 vui l\u00f2ng nh\u1eadp \u0111\u01b0\u1eddng d\u1eabn h\u00ecnh \u1ea3nh h\u1ee3p l\u1ec7.';
                        actorModalError.style.display = 'block';
                    }
                    return;
                }

                const body = new URLSearchParams();
                body.set('action', actorModalAction.value);
                body.set('actorId', actorModalId.value);
                body.set('actorName', nameVal);
                body.set('avatarUrl', urlVal);

                try {
                    const res = await fetch(ctx() + '/admin/actors', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8' },
                        body: body.toString()
                    });
                    const data = await res.json();
                    if (!data.ok) {
                        if (actorModalError) {
                            actorModalError.textContent = isEn() ? data.errorEn : data.errorVi;
                            actorModalError.style.display = 'block';
                        }
                        return;
                    }
                    refreshActorSelect(data.actors || [], data.selectedId);
                    if (actorModalAction.value === 'edit') {
                        syncExistingCastChip(data.selectedId, actorModalName.value.trim(), actorModalAvatar.value.trim());
                    }
                    closeActorModal();
                } catch (err) {
                    if (actorModalError) {
                        actorModalError.textContent = isEn() ? 'Network error.' : 'L\u1ed7i k\u1ebft n\u1ed1i m\u1ea1ng.';
                        actorModalError.style.display = 'block';
                    }
                }
            });
        }

        if (deleteActorBtn && actorSelect) {
            deleteActorBtn.addEventListener('click', async function () {
                const opt = actorSelect.options[actorSelect.selectedIndex];
                if (!opt) return;
                const actorId = opt.value;
                const actorName = opt.getAttribute('data-name') || opt.textContent;
                const en = isEn();

                let confirmed = false;
                if (typeof Swal !== 'undefined') {
                    const r = await Swal.fire({
                        title: en ? 'Delete actor?' : 'X\u00f3a di\u1ec5n vi\u00ean?',
                        text: actorName,
                        icon: 'warning',
                        showCancelButton: true,
                        confirmButtonColor: '#e11d48',
                        cancelButtonColor: '#374151',
                        confirmButtonText: en ? 'Delete' : 'X\u00f3a',
                        cancelButtonText: en ? 'Cancel' : 'H\u1ee7y b\u1ecf',
                        background: '#141824',
                        color: '#f9fafb'
                    });
                    confirmed = r.isConfirmed;
                } else {
                    confirmed = window.confirm((en ? 'Delete actor: ' : 'X\u00f3a di\u1ec5n vi\u00ean: ') + actorName);
                }
                if (!confirmed) return;

                const body = new URLSearchParams();
                body.set('action', 'delete');
                body.set('actorId', actorId);
                try {
                    const res = await fetch(ctx() + '/admin/actors', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8' },
                        body: body.toString()
                    });
                    const data = await res.json();
                    if (data.ok) {
                        refreshActorSelect(data.actors || [], '');
                        const chip = castList ? castList.querySelector('.svc-cast-chip[data-actor-id="' + actorId + '"]') : null;
                        if (chip) chip.remove();
                    }
                } catch (err) {}
            });
        }

        function setupMovieGallery() {
            const urlInput = document.getElementById('svcGalleryUrlInput');
            const captionInput = document.getElementById('svcGalleryCaptionInput');
            const addUrlBtn = document.getElementById('svcAddGalleryUrlBtn');
            const dropZone = document.getElementById('svcGalleryDropZone');
            const fileInput = document.getElementById('svcGalleryFileInput');
            const galleryList = document.getElementById('svcMovieGalleryList');
            if (!galleryList) return;

            function appendGalleryCard(url, caption) {
                const safeUrl = String(url || '').trim();
                const safeCaption = String(caption || '').trim();
                if (!safeUrl) return;

                const card = document.createElement('div');
                card.className = 'svc-gallery-admin-card';

                const hUrl = document.createElement('input');
                hUrl.type = 'hidden';
                hUrl.name = 'galleryImageUrls';
                hUrl.value = safeUrl;

                const hCap = document.createElement('input');
                hCap.type = 'hidden';
                hCap.name = 'galleryCaptions';
                hCap.value = safeCaption;

                const thumb = document.createElement('div');
                thumb.className = 'svc-gallery-card-thumb';

                const img = document.createElement('img');
                img.src = safeUrl;
                img.alt = safeCaption;
                img.loading = 'lazy';

                const rmBtn = document.createElement('button');
                rmBtn.type = 'button';
                rmBtn.className = 'svc-gallery-card-remove';
                rmBtn.title = isEn() ? 'Remove' : 'X\u00f3a';
                rmBtn.innerHTML = '<i class="ti ti-x"></i>';

                thumb.appendChild(img);
                thumb.appendChild(rmBtn);

                const capEl = document.createElement('div');
                capEl.className = 'svc-gallery-card-caption';
                const capSpan = document.createElement('span');
                capSpan.textContent = safeCaption || '-';
                capEl.appendChild(capSpan);

                card.appendChild(hUrl);
                card.appendChild(hCap);
                card.appendChild(thumb);
                card.appendChild(capEl);
                galleryList.appendChild(card);
            }

            galleryList.addEventListener('click', function (e) {
                const rmBtn = e.target.closest('.svc-gallery-card-remove');
                if (!rmBtn) return;
                const card = rmBtn.closest('.svc-gallery-admin-card');
                if (card) card.remove();
            });

            if (addUrlBtn && urlInput) {
                addUrlBtn.addEventListener('click', function () {
                    const url = urlInput.value.trim();
                    const caption = captionInput ? captionInput.value.trim() : '';
                    if (!url) {
                        showFormError(isEn() ? 'Please enter an image URL.' : 'Vui l\u00f2ng nh\u1eadp \u0111\u01b0\u1eddng d\u1eabn \u1ea3nh.');
                        return;
                    }
                    if (!/^https?:\/\/.+/i.test(url)) {
                        showFormError(isEn() ? 'Image URL must start with http:// or https://.' : '\u0110\u01b0\u1eddng d\u1eabn \u1ea3nh ph\u1ea3i b\u1eaft \u0111\u1ea7u b\u1eb1ng http:// ho\u1eb7c https://.');
                        return;
                    }
                    if (/(youtube\.com|youtu\.be)/i.test(url)) {
                        showFormError(isEn() ? 'Gallery only accepts image URLs, not YouTube links.' : 'B\u1ed9 s\u01b0u t\u1eadp ch\u1ec9 nh\u1eadn link \u1ea3nh, kh\u00f4ng nh\u1eadn link YouTube.');
                        return;
                    }
                    hideFormError();
                    appendGalleryCard(url, caption);
                    urlInput.value = '';
                    if (captionInput) captionInput.value = '';
                });
            }

            async function uploadGalleryFiles(files) {
                if (!files || !files.length) return;
                const caption = captionInput ? captionInput.value.trim() : '';
                if (dropZone) dropZone.classList.add('is-uploading');

                for (let i = 0; i < files.length; i++) {
                    const file = files[i];
                    if (!file.type || !file.type.startsWith('image/')) {
                        showFormError(isEn() ? 'Only image files are supported.' : 'Ch\u1ec9 h\u1ed7 tr\u1ee3 t\u1ec7p h\u00ecnh \u1ea3nh.');
                        continue;
                    }
                    if (file.size > 10 * 1024 * 1024) {
                        showFormError(isEn() ? 'Image exceeds 10MB limit.' : 'Dung l\u01b0\u1ee3ng \u1ea3nh v\u01b0\u1ee3t qu\u00e1 10MB.');
                        continue;
                    }
                    const fd = new FormData();
                    fd.append('file', file);
                    try {
                        const res = await fetch(ctx() + '/admin/upload-image', {
                            method: 'POST',
                            body: fd
                        });
                        const data = await res.json();
                        if (res.ok && data && data.success && data.url) {
                            hideFormError();
                            appendGalleryCard(data.url, caption || file.name.replace(/\.[^.]+$/, ''));
                        } else {
                            showFormError((data && data.error) || (isEn() ? 'Image upload failed.' : 'T\u1ea3i \u1ea3nh l\u00ean th\u1ea5t b\u1ea1i.'));
                        }
                    } catch (err) {
                        showFormError(isEn() ? 'Unable to upload image.' : 'Kh\u00f4ng th\u1ec3 t\u1ea3i \u1ea3nh l\u00ean.');
                    }
                }

                if (dropZone) dropZone.classList.remove('is-uploading');
                if (fileInput) fileInput.value = '';
            }

            if (dropZone && fileInput) {
                dropZone.addEventListener('click', function () {
                    fileInput.click();
                });
                dropZone.addEventListener('keydown', function (e) {
                    if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        fileInput.click();
                    }
                });
                fileInput.addEventListener('change', function () {
                    uploadGalleryFiles(fileInput.files);
                });
                ['dragenter', 'dragover'].forEach(function (evtName) {
                    dropZone.addEventListener(evtName, function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        dropZone.classList.add('is-dragover');
                    });
                });
                ['dragleave', 'drop'].forEach(function (evtName) {
                    dropZone.addEventListener(evtName, function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        dropZone.classList.remove('is-dragover');
                    });
                });
                dropZone.addEventListener('drop', function (e) {
                    const dt = e.dataTransfer;
                    if (dt && dt.files) {
                        uploadGalleryFiles(dt.files);
                    }
                });
            }
        }

        setupMovieGallery();
    }

    function setupComboModal() {
        const modal = document.getElementById('svcComboModal');
        const openAddBtn = document.getElementById('svcOpenAddComboBtn');
        const closeBtn = document.getElementById('svcCloseComboModalBtn');
        const cancelBtn = document.getElementById('svcCancelComboModalBtn');
        if (!modal) return;

        const titleEl = document.getElementById('svcComboModalTitle');
        const actionEl = document.getElementById('svcComboAction');
        const idEl = document.getElementById('svcComboId');
        const codeEl = document.getElementById('svcComboCode');
        const priceEl = document.getElementById('svcComboPrice');
        const nameEl = document.getElementById('svcComboName');
        const nameEnEl = document.getElementById('svcComboNameEn');
        const descEl = document.getElementById('svcComboDesc');
        const descEnEl = document.getElementById('svcComboDescEn');
        const badgeEl = document.getElementById('svcComboBadge');
        const imageEl = document.getElementById('svcComboImage');
        const comboForm = document.getElementById('svcComboForm');
        const comboImgErr = document.getElementById('svcComboImgError');
        const comboPreview = createImageUrlPreview(
            imageEl,
            document.getElementById('svcComboPreviewImg'),
            document.getElementById('svcComboPreviewStatus')
        );

        function close() { modal.classList.remove('open'); }
        if (openAddBtn) {
            openAddBtn.addEventListener('click', function () {
                if (titleEl) titleEl.textContent = isEn() ? 'Add New Combo' : 'Th\u00eam Combo M\u1edbi';
                if (actionEl) actionEl.value = 'add';
                if (idEl) idEl.value = '';
                if (codeEl) codeEl.value = '';
                if (priceEl) priceEl.value = '';
                if (nameEl) nameEl.value = '';
                if (nameEnEl) nameEnEl.value = '';
                if (descEl) descEl.value = '';
                if (descEnEl) descEnEl.value = '';
                if (badgeEl) badgeEl.value = '';
                if (imageEl) imageEl.value = '';
                if (comboImgErr) comboImgErr.style.display = 'none';
                comboPreview.refresh();
                modal.classList.add('open');
            });
        }
        document.querySelectorAll('.svc-open-edit-combo-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                if (titleEl) titleEl.textContent = isEn() ? 'Edit Combo' : 'Ch\u1ec9nh S\u1eeda Combo';
                if (actionEl) actionEl.value = 'edit';
                if (idEl) idEl.value = btn.getAttribute('data-combo-id') || '';
                if (codeEl) codeEl.value = btn.getAttribute('data-combo-code') || '';
                if (priceEl) priceEl.value = btn.getAttribute('data-combo-price') || '0';
                if (nameEl) nameEl.value = btn.getAttribute('data-combo-name') || '';
                if (nameEnEl) nameEnEl.value = btn.getAttribute('data-combo-name-en') || '';
                if (descEl) descEl.value = btn.getAttribute('data-combo-desc') || '';
                if (descEnEl) descEnEl.value = btn.getAttribute('data-combo-desc-en') || '';
                if (badgeEl) badgeEl.value = btn.getAttribute('data-combo-badge') || '';
                if (imageEl) imageEl.value = btn.getAttribute('data-combo-image') || '';
                if (comboImgErr) comboImgErr.style.display = 'none';
                comboPreview.refresh();
                modal.classList.add('open');
            });
        });
        if (comboForm) {
            comboForm.addEventListener('submit', function (e) {
                if (comboImgErr) comboImgErr.style.display = 'none';
                if (imageEl && imageEl.value.trim() && !comboPreview.isValid()) {
                    e.preventDefault();
                    if (comboImgErr) {
                        comboImgErr.textContent = isEn()
                            ? 'Image URL cannot be loaded. Please paste a direct image link (.jpg, .png, .webp...).'
                            : 'Link \u1ea3nh kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c. Vui l\u00f2ng d\u00e1n link \u1ea3nh tr\u1ef1c ti\u1ebfp (.jpg, .png, .webp...).';
                        comboImgErr.style.display = 'block';
                    }
                }
            });
        }
        if (closeBtn) closeBtn.addEventListener('click', close);
        if (cancelBtn) cancelBtn.addEventListener('click', close);
        modal.addEventListener('click', function (e) { if (e.target === modal) close(); });
    }

    function setupPricingModal() {
        const modal = document.getElementById('svcPricingModal');
        const openAddBtn = document.getElementById('svcOpenAddPricingBtn');
        const closeBtn = document.getElementById('svcClosePricingModalBtn');
        const cancelBtn = document.getElementById('svcCancelPricingModalBtn');
        if (!modal) return;

        const titleEl = document.getElementById('svcPricingModalTitle');
        const actionEl = document.getElementById('svcPricingAction');
        const addOnlyWrap = document.getElementById('svcPricingAddOnlyFields');
        const idEl = document.getElementById('svcPricingRuleId');
        const codeEl = document.getElementById('svcPricingRuleCode');
        const ruleTypeEl = document.getElementById('svcPricingRuleType');
        const condEl = document.getElementById('svcPricingConditionKey');
        const nameEl = document.getElementById('svcPricingRuleName');
        const nameEnEl = document.getElementById('svcPricingRuleNameEn');
        const typeEl = document.getElementById('svcPricingAdjType');
        const valEl = document.getElementById('svcPricingAdjVal');

        const condTimeWrap = document.getElementById('svcPricingCondTime');
        const condDayWrap = document.getElementById('svcPricingCondDay');
        const condAudienceWrap = document.getElementById('svcPricingCondAudience');
        const timeStartEl = document.getElementById('svcPricingTimeStart');
        const timeEndEl = document.getElementById('svcPricingTimeEnd');
        const timeDateEl = document.getElementById('svcPricingTimeDate');
        const dayModeEl = document.getElementById('svcPricingDayMode');
        const dateStartEl = document.getElementById('svcPricingDateStart');
        const dateEndEl = document.getElementById('svcPricingDateEnd');
        const dayRangeFields = document.querySelectorAll('.svc-day-range-field');
        const fixedWrap = document.getElementById('svcPricingFixedWrap');
        const percentWrap = document.getElementById('svcPricingPercentWrap');
        const percentSlider = document.getElementById('svcPricingPercentSlider');
        const percentBadge = document.getElementById('svcPricingPercentBadge');

        function isoToDmy(iso) {
            const s = (iso || '').trim();
            const m = s.match(/^(\d{4})-(\d{2})-(\d{2})$/);
            return m ? (m[3] + '/' + m[2] + '/' + m[1]) : s;
        }

        function normalize24hInput(inputEl) {
            if (!inputEl) return;
            inputEl.addEventListener('blur', function () {
                let v = (inputEl.value || '').trim();
                if (/^\d{4}$/.test(v)) {
                    v = v.slice(0, 2) + ':' + v.slice(2);
                } else if (/^\d{1}:\d{2}$/.test(v)) {
                    v = '0' + v;
                }
                inputEl.value = v;
            });
        }
        normalize24hInput(timeStartEl);
        normalize24hInput(timeEndEl);

        if (typeof flatpickr !== 'undefined') {
            [timeStartEl, timeEndEl].forEach(function (el) {
                if (!el) return;
                flatpickr(el, {
                    enableTime: true,
                    noCalendar: true,
                    dateFormat: 'H:i',
                    time_24hr: true,
                    minuteIncrement: 5,
                    allowInput: true
                });
            });
            [timeDateEl, dateStartEl, dateEndEl].forEach(function (el) {
                if (!el) return;
                flatpickr(el, {
                    dateFormat: 'd/m/Y',
                    allowInput: true
                });
            });
        }

        function syncPickerValue(el, val) {
            if (!el) return;
            el.value = val || '';
            if (el._flatpickr) {
                if (val) {
                    el._flatpickr.setDate(val, false);
                } else {
                    el._flatpickr.clear();
                }
            }
        }

        function updatePercentBadge(val) {
            const n = Math.max(-100, Math.min(100, Math.round(Number(val) || 0)));
            if (valEl) valEl.value = String(n);
            if (percentSlider) percentSlider.value = String(n);
            if (!percentBadge) return;
            const en = isEn();
            if (n < 0) {
                percentBadge.textContent = (en ? 'Discount ' : 'Gi\u1ea3m ') + Math.abs(n) + '%';
                percentBadge.style.color = '#34d399';
            } else if (n > 0) {
                percentBadge.textContent = (en ? 'Surcharge +' : 'Ph\u1ee5 thu +') + n + '%';
                percentBadge.style.color = '#fbbf24';
            } else {
                percentBadge.textContent = '0%';
                percentBadge.style.color = '#9ca3af';
            }
        }

        function syncAdjType() {
            const isPercent = typeEl && typeEl.value === 'PERCENT';
            if (fixedWrap) fixedWrap.style.display = isPercent ? 'none' : 'block';
            if (percentWrap) percentWrap.style.display = isPercent ? 'block' : 'none';
            if (valEl) valEl.required = !isPercent;
            if (isPercent) {
                const cur = Number(valEl ? valEl.value : -10);
                const clamped = (!isNaN(cur) && valEl && valEl.value !== '')
                    ? Math.max(-100, Math.min(100, Math.round(cur)))
                    : -10;
                updatePercentBadge(clamped);
            }
        }

        if (typeEl) typeEl.addEventListener('change', syncAdjType);
        if (percentSlider) {
            percentSlider.addEventListener('input', function () {
                updatePercentBadge(percentSlider.value);
            });
        }

        function syncDayMode() {
            const isRange = dayModeEl && dayModeEl.value === 'RANGE';
            dayRangeFields.forEach(function (el) {
                el.style.display = isRange ? '' : 'none';
            });
            if (dateStartEl) dateStartEl.required = isRange && ruleTypeEl && ruleTypeEl.value === 'DAY_TYPE';
            if (dateEndEl) dateEndEl.required = isRange && ruleTypeEl && ruleTypeEl.value === 'DAY_TYPE';
        }

        function syncRuleType() {
            const rt = ruleTypeEl ? ruleTypeEl.value : 'TIME_SLOT';
            if (condTimeWrap) condTimeWrap.style.display = rt === 'TIME_SLOT' ? 'grid' : 'none';
            if (condDayWrap) condDayWrap.style.display = rt === 'DAY_TYPE' ? 'block' : 'none';
            if (condAudienceWrap) condAudienceWrap.style.display = rt === 'AUDIENCE' ? 'block' : 'none';
            if (timeStartEl) timeStartEl.required = rt === 'TIME_SLOT';
            if (timeEndEl) timeEndEl.required = rt === 'TIME_SLOT';
            if (condEl) condEl.required = rt === 'AUDIENCE';
            syncDayMode();
        }

        function fillConditionInputs(ruleType, rawCond) {
            const key = (rawCond || '').trim();
            if (ruleType === 'TIME_SLOT') {
                syncPickerValue(timeDateEl, '');
                if (/^EARLY_BIRD$/i.test(key)) {
                    syncPickerValue(timeStartEl, '00:00');
                    syncPickerValue(timeEndEl, '09:59');
                } else if (/^LATE_NIGHT$/i.test(key)) {
                    syncPickerValue(timeStartEl, '22:00');
                    syncPickerValue(timeEndEl, '23:59');
                } else if (/^TIME:/i.test(key)) {
                    const body = key.substring(5);
                    const atParts = body.split('@');
                    const rangeParts = (atParts[0] || '').split('-');
                    if (rangeParts[0]) syncPickerValue(timeStartEl, rangeParts[0].trim());
                    if (rangeParts[1]) syncPickerValue(timeEndEl, rangeParts[1].trim());
                    if (atParts[1]) syncPickerValue(timeDateEl, isoToDmy(atParts[1]));
                } else {
                    syncPickerValue(timeStartEl, '08:00');
                    syncPickerValue(timeEndEl, '15:40');
                }
            } else if (ruleType === 'DAY_TYPE') {
                if (/^RANGE:/i.test(key)) {
                    const parts = key.substring(6).split('..');
                    if (dayModeEl) dayModeEl.value = 'RANGE';
                    syncPickerValue(dateStartEl, isoToDmy(parts[0] || ''));
                    syncPickerValue(dateEndEl, isoToDmy(parts[1] || ''));
                } else if (/^WEEKEND$/i.test(key)) {
                    if (dayModeEl) dayModeEl.value = 'WEEKEND';
                    syncPickerValue(dateStartEl, '');
                    syncPickerValue(dateEndEl, '');
                } else {
                    if (dayModeEl) dayModeEl.value = 'WEEKDAY';
                    syncPickerValue(dateStartEl, '');
                    syncPickerValue(dateEndEl, '');
                }
            } else if (ruleType === 'AUDIENCE') {
                if (condEl) condEl.value = key;
            }
            syncRuleType();
        }

        if (ruleTypeEl) ruleTypeEl.addEventListener('change', syncRuleType);
        if (dayModeEl) dayModeEl.addEventListener('change', syncDayMode);

        function close() { modal.classList.remove('open'); }
        if (openAddBtn) {
            openAddBtn.addEventListener('click', function () {
                if (titleEl) titleEl.textContent = isEn() ? 'Add New Pricing Rule' : 'Th\u00eam Quy T\u1eafc Gi\u00e1 M\u1edbi';
                if (actionEl) actionEl.value = 'add';
                if (addOnlyWrap) addOnlyWrap.style.display = 'grid';
                if (idEl) idEl.value = '';
                if (codeEl) { codeEl.value = ''; codeEl.required = true; }
                if (ruleTypeEl) ruleTypeEl.value = 'TIME_SLOT';
                if (condEl) condEl.value = '';
                if (nameEl) nameEl.value = '';
                if (nameEnEl) nameEnEl.value = '';
                if (typeEl) typeEl.value = 'FIXED';
                if (valEl) valEl.value = '';
                syncAdjType();
                fillConditionInputs('TIME_SLOT', '');
                modal.classList.add('open');
            });
        }
        document.querySelectorAll('.svc-open-edit-pricing-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                const rt = btn.getAttribute('data-rule-type') || 'TIME_SLOT';
                const ck = btn.getAttribute('data-condition-key') || '';
                if (titleEl) titleEl.textContent = isEn() ? 'Edit Pricing Rule' : 'Ch\u1ec9nh S\u1eeda Quy T\u1eafc Gi\u00e1';
                if (actionEl) actionEl.value = 'edit';
                if (addOnlyWrap) addOnlyWrap.style.display = 'none';
                if (codeEl) codeEl.required = false;
                if (idEl) idEl.value = btn.getAttribute('data-rule-id') || '';
                if (ruleTypeEl) ruleTypeEl.value = rt;
                if (nameEl) nameEl.value = btn.getAttribute('data-rule-name') || '';
                if (nameEnEl) nameEnEl.value = btn.getAttribute('data-rule-name-en') || '';
                if (typeEl) typeEl.value = btn.getAttribute('data-adj-type') || 'FIXED';
                if (valEl) valEl.value = Math.round(parseFloat(btn.getAttribute('data-adj-val') || '0')) || 0;
                syncAdjType();
                fillConditionInputs(rt, ck);
                modal.classList.add('open');
            });
        });
        if (closeBtn) closeBtn.addEventListener('click', close);
        if (cancelBtn) cancelBtn.addEventListener('click', close);
        modal.addEventListener('click', function (e) { if (e.target === modal) close(); });
    }

    function setupWordEditModal() {
        const modal = document.getElementById('svcWordModal');
        const closeBtn = document.getElementById('svcCloseWordModalBtn');
        const cancelBtn = document.getElementById('svcCancelWordModalBtn');
        if (!modal) return;

        const idEl = document.getElementById('svcEditWordId');
        const patternEl = document.getElementById('svcEditWordPattern');
        const matchEl = document.getElementById('svcEditWordMatchType');
        const catEl = document.getElementById('svcEditWordCategory');
        const sevEl = document.getElementById('svcEditWordSeverity');

        function close() { modal.classList.remove('open'); }
        document.querySelectorAll('.svc-open-edit-word-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                if (idEl) idEl.value = btn.getAttribute('data-word-id') || '';
                if (patternEl) patternEl.value = btn.getAttribute('data-pattern') || '';
                if (matchEl) matchEl.value = btn.getAttribute('data-match-type') || 'WORD';
                if (catEl) catEl.value = btn.getAttribute('data-category') || 'VI_PROFANITY';
                if (sevEl) sevEl.value = btn.getAttribute('data-severity') || '2';
                modal.classList.add('open');
            });
        });
        if (closeBtn) closeBtn.addEventListener('click', close);
        if (cancelBtn) cancelBtn.addEventListener('click', close);
        modal.addEventListener('click', function (e) { if (e.target === modal) close(); });
    }

    function setupSettingsThemeForm() {
        const form = document.getElementById('svcSettingsForm');
        if (!form) return;

        const effectSelect = document.getElementById('svcThemeEffectSelect');
        const faviconInput = document.getElementById('svcFaviconUrl');
        const clearFaviconBtn = document.getElementById('svcClearFaviconBtn');
        const faviconErrEl = document.getElementById('svcFaviconError');
        const bgInput = document.getElementById('svcThemeBgUrl');
        const clearBgBtn = document.getElementById('svcClearThemeBgBtn');
        const bgErrEl = document.getElementById('svcThemeBgError');
        const opacityInput = document.getElementById('svcThemeBgOpacity');
        const opacityLabel = document.getElementById('svcOpacityLabel');

        const faviconPreview = createImageUrlPreview(
            faviconInput,
            document.getElementById('svcFaviconPreviewImg'),
            document.getElementById('svcFaviconPreviewStatus')
        );
        const bgPreview = createImageUrlPreview(
            bgInput,
            document.getElementById('svcThemeBgPreviewImg'),
            document.getElementById('svcThemeBgPreviewStatus')
        );

        form.querySelectorAll('input[name="themePreset"]').forEach(function (radio) {
            radio.addEventListener('change', function () {
                const suggested = radio.getAttribute('data-default-effect');
                if (effectSelect && suggested) {
                    effectSelect.value = suggested;
                }
            });
        });

        if (clearFaviconBtn && faviconInput) {
            clearFaviconBtn.addEventListener('click', function () {
                faviconInput.value = '';
                if (faviconErrEl) faviconErrEl.style.display = 'none';
                faviconPreview.refresh();
            });
        }

        if (clearBgBtn && bgInput) {
            clearBgBtn.addEventListener('click', function () {
                bgInput.value = '';
                if (bgErrEl) bgErrEl.style.display = 'none';
                bgPreview.refresh();
            });
        }

        if (opacityInput && opacityLabel) {
            const syncOp = function () {
                opacityLabel.textContent = Math.round(Number(opacityInput.value || 0.72) * 100) + '%';
            };
            syncOp();
            opacityInput.addEventListener('input', syncOp);
        }

        form.addEventListener('submit', function (e) {
            if (faviconErrEl) faviconErrEl.style.display = 'none';
            if (bgErrEl) bgErrEl.style.display = 'none';
            if (faviconInput && faviconInput.value.trim() && !faviconPreview.isValid()) {
                e.preventDefault();
                if (faviconErrEl) {
                    faviconErrEl.textContent = isEn()
                        ? 'Favicon URL could not be loaded as an image. Please paste a direct image URL (.ico, .png, .jpg...).'
                        : 'Link Favicon kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c. Vui l\u00f2ng d\u00e1n link \u1ea3nh tr\u1ef1c ti\u1ebfp (.ico, .png, .jpg...).';
                    faviconErrEl.style.display = 'block';
                }
                return;
            }
            if (bgInput && bgInput.value.trim() && !bgPreview.isValid()) {
                e.preventDefault();
                if (bgErrEl) {
                    bgErrEl.textContent = isEn()
                        ? 'Background URL could not be loaded as an image. Please paste a direct image URL (.jpg, .png, .webp...).'
                        : 'Link \u1ea3nh n\u1ec1n kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c. Vui l\u00f2ng d\u00e1n link \u1ea3nh tr\u1ef1c ti\u1ebfp (.jpg, .png, .webp...).';
                    bgErrEl.style.display = 'block';
                }
            }
        });
    }

    function setupFaqModal() {
        const modal = document.getElementById('svcFaqModal');
        const openAddBtn = document.getElementById('svcOpenAddFaqBtn');
        const closeBtn = document.getElementById('svcCloseFaqModalBtn');
        const cancelBtn = document.getElementById('svcCancelFaqModalBtn');
        if (!modal) return;

        const titleEl = document.getElementById('svcFaqModalTitle');
        const actionEl = document.getElementById('svcFaqAction');
        const idEl = document.getElementById('svcFaqId');
        const orderEl = document.getElementById('svcFaqOrder');
        const catViEl = document.getElementById('svcFaqCatVi');
        const catEnEl = document.getElementById('svcFaqCatEn');
        const qViEl = document.getElementById('svcFaqQVi');
        const qEnEl = document.getElementById('svcFaqQEn');
        const aViEl = document.getElementById('svcFaqAVi');
        const aEnEl = document.getElementById('svcFaqAEn');

        function close() { modal.classList.remove('open'); }
        if (openAddBtn) {
            openAddBtn.addEventListener('click', function () {
                if (titleEl) titleEl.textContent = isEn() ? 'Add FAQ Item' : 'Th\u00eam C\u00e2u H\u1ecfi FAQ';
                if (actionEl) actionEl.value = 'addFaq';
                if (idEl) idEl.value = '';
                if (orderEl) orderEl.value = '1';
                if (catViEl) catViEl.value = '';
                if (catEnEl) catEnEl.value = '';
                if (qViEl) qViEl.value = '';
                if (qEnEl) qEnEl.value = '';
                if (aViEl) aViEl.value = '';
                if (aEnEl) aEnEl.value = '';
                modal.classList.add('open');
            });
        }
        document.querySelectorAll('.svc-open-edit-faq-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                if (titleEl) titleEl.textContent = isEn() ? 'Edit FAQ Item' : 'Ch\u1ec9nh S\u1eeda C\u00e2u H\u1ecfi FAQ';
                if (actionEl) actionEl.value = 'editFaq';
                if (idEl) idEl.value = btn.getAttribute('data-faq-id') || '';
                if (orderEl) orderEl.value = btn.getAttribute('data-sort-order') || '1';
                if (catViEl) catViEl.value = btn.getAttribute('data-cat-vi') || '';
                if (catEnEl) catEnEl.value = btn.getAttribute('data-cat-en') || '';
                if (qViEl) qViEl.value = btn.getAttribute('data-q-vi') || '';
                if (qEnEl) qEnEl.value = btn.getAttribute('data-q-en') || '';
                if (aViEl) aViEl.value = btn.getAttribute('data-a-vi') || '';
                if (aEnEl) aEnEl.value = btn.getAttribute('data-a-en') || '';
                modal.classList.add('open');
            });
        });
        if (closeBtn) closeBtn.addEventListener('click', close);
        if (cancelBtn) cancelBtn.addEventListener('click', close);
        modal.addEventListener('click', function (e) { if (e.target === modal) close(); });
    }

    function setupInfoPageModal() {
        var modal = document.getElementById('svcInfoPageModal');
        var form = document.getElementById('svcInfoPageForm');
        if (!modal || !form) return;

        var ctx = modal.getAttribute('data-ctx') || window.SVC_CONTEXT_PATH || '';
        var keyInput = document.getElementById('svcPageKey');
        var labelPreview = document.getElementById('svcPageLabelPreview');
        var titleVi = document.getElementById('svcPageTitleVi');
        var titleEn = document.getElementById('svcPageTitleEn');
        var contentVi = document.getElementById('svcPageContentVi');
        var contentEn = document.getElementById('svcPageContentEn');
        var heroInput = document.getElementById('svcPageHeroUrl');
        var heroImg = document.getElementById('svcPageHeroPreview');
        var heroStatus = document.getElementById('svcPageHeroStatus');
        var clearHeroBtn = document.getElementById('svcClearHeroImageBtn');
        var loadDefaultBtn = document.getElementById('svcLoadDefaultInfoBtn');
        var closeBtn = document.getElementById('svcCloseInfoPageModalBtn');
        var cancelBtn = document.getElementById('svcCancelInfoPageModalBtn');

        var heroPreview = createImageUrlPreview(heroInput, heroImg, heroStatus);

        function extractBlockText(root) {
            if (!root) return '';
            var blocks = root.querySelectorAll('h2, h3, h4, p, li');
            if (!blocks.length) {
                return (root.textContent || '').replace(/\s+/g, ' ').trim();
            }
            var lines = [];
            blocks.forEach(function (el) {
                if (el.tagName === 'P' && el.closest('li')) return;
                var txt = (el.textContent || '').replace(/\s+/g, ' ').trim();
                if (!txt) return;
                if (el.tagName === 'LI') {
                    lines.push('- ' + txt);
                } else {
                    lines.push(txt);
                }
            });
            return lines.join('\n\n');
        }

        function fetchDefaultInfo(pageKey) {
            return fetch(ctx + '/info?page=' + encodeURIComponent(pageKey) + '&previewDefault=1', {
                credentials: 'same-origin'
            }).then(function (res) {
                if (!res.ok) throw new Error('HTTP ' + res.status);
                return res.text();
            }).then(function (html) {
                var doc = new DOMParser().parseFromString(html, 'text/html');
                var panel = doc.querySelector('.svc-info-panel[data-info-panel="' + pageKey + '"]');
                if (!panel) return null;
                var titleEl = panel.querySelector('.svc-info-title');
                var tViEl = titleEl ? titleEl.querySelector('.svc-lang-vi') : null;
                var tEnEl = titleEl ? titleEl.querySelector('.svc-lang-en') : null;
                var tVi = (tViEl ? tViEl.textContent : (titleEl ? titleEl.textContent : '')).replace(/\s+/g, ' ').trim();
                var tEn = (tEnEl ? tEnEl.textContent : tVi).replace(/\s+/g, ' ').trim();

                var prose = panel.querySelector('.svc-info-prose') || panel;
                var cViEl = panel.querySelector('.svc-lang-vi') || prose;
                var cEnEl = panel.querySelector('.svc-lang-en') || cViEl;
                var cVi = extractBlockText(cViEl);
                var cEn = extractBlockText(cEnEl);

                var heroEl = panel.querySelector('.svc-info-hero img');
                var rawHero = heroEl ? (heroEl.getAttribute('src') || '') : '';
                var heroUrl = /^https?:\/\//i.test(rawHero) ? rawHero : '';
                return { titleVi: tVi, titleEn: tEn, contentVi: cVi, contentEn: cEn, heroUrl: heroUrl };
            });
        }

        function openModal(btn) {
            var pageKey = btn.getAttribute('data-page-key') || '';
            var isCustom = btn.getAttribute('data-is-custom') === 'true';
            keyInput.value = pageKey;
            var lblVi = btn.getAttribute('data-label-vi') || '';
            var lblEn = btn.getAttribute('data-label-en') || '';
            if (labelPreview) {
                labelPreview.textContent = lblVi + ' / ' + lblEn + ' (?page=' + pageKey + ')';
            }
            titleVi.value = btn.getAttribute('data-title-vi') || '';
            titleEn.value = btn.getAttribute('data-title-en') || '';
            contentVi.value = btn.getAttribute('data-content-vi') || '';
            contentEn.value = btn.getAttribute('data-content-en') || '';
            heroInput.value = btn.getAttribute('data-hero-url') || '';
            heroPreview.refresh();
            modal.classList.add('open');

            if (!isCustom || !contentVi.value.trim() || !contentEn.value.trim()) {
                fetchDefaultInfo(pageKey).then(function (def) {
                    if (!def || keyInput.value !== pageKey) return;
                    if (!titleVi.value.trim() && def.titleVi) titleVi.value = def.titleVi;
                    if (!titleEn.value.trim() && def.titleEn) titleEn.value = def.titleEn;
                    if (!contentVi.value.trim() && def.contentVi) contentVi.value = def.contentVi;
                    if (!contentEn.value.trim() && def.contentEn) contentEn.value = def.contentEn;
                    if (!heroInput.value.trim() && def.heroUrl) {
                        heroInput.value = def.heroUrl;
                        heroPreview.refresh();
                    }
                }).catch(function () {});
            }
        }

        function closeModal() {
            modal.classList.remove('open');
        }

        document.querySelectorAll('.svc-open-edit-info-page-btn').forEach(function (btn) {
            btn.addEventListener('click', function () { openModal(btn); });
        });
        if (loadDefaultBtn) {
            loadDefaultBtn.addEventListener('click', function () {
                var pageKey = keyInput.value;
                if (!pageKey) return;
                loadDefaultBtn.disabled = true;
                fetchDefaultInfo(pageKey).then(function (def) {
                    if (!def || keyInput.value !== pageKey) return;
                    if (def.titleVi) titleVi.value = def.titleVi;
                    if (def.titleEn) titleEn.value = def.titleEn;
                    contentVi.value = def.contentVi || '';
                    contentEn.value = def.contentEn || '';
                    heroInput.value = def.heroUrl || '';
                    heroPreview.refresh();
                }).catch(function () {}).finally(function () {
                    loadDefaultBtn.disabled = false;
                });
            });
        }
        if (clearHeroBtn) {
            clearHeroBtn.addEventListener('click', function () {
                heroInput.value = '';
                heroPreview.refresh();
            });
        }
        if (closeBtn) closeBtn.addEventListener('click', closeModal);
        if (cancelBtn) cancelBtn.addEventListener('click', closeModal);
        modal.addEventListener('click', function (e) {
            if (e.target === modal) closeModal();
        });
        form.addEventListener('submit', function (e) {
            if (!heroPreview.isValid()) {
                e.preventDefault();
                heroInput.focus();
            }
        });
    }

    function setupCinemaModal() {
        var modal = document.getElementById('svcCinemaModal');
        var form = document.getElementById('svcCinemaForm');
        if (!modal || !form) return;

        var titleEl = document.getElementById('svcCinemaModalTitle');
        var actionEl = document.getElementById('svcCinemaAction');
        var idEl = document.getElementById('svcCinemaId');
        var cityVi = document.getElementById('svcCinemaCityVi');
        var cityEn = document.getElementById('svcCinemaCityEn');
        var nameVi = document.getElementById('svcCinemaNameVi');
        var nameEn = document.getElementById('svcCinemaNameEn');
        var addressVi = document.getElementById('svcCinemaAddressVi');
        var addressEn = document.getElementById('svcCinemaAddressEn');
        var hotline = document.getElementById('svcCinemaHotline');
        var fax = document.getElementById('svcCinemaFax');
        var lat = document.getElementById('svcCinemaLat');
        var lng = document.getElementById('svcCinemaLng');
        var mapQuery = document.getElementById('svcCinemaMapQuery');
        var findCoordsBtn = document.getElementById('svcFindCoordsBtn');
        var geoStatus = document.getElementById('svcGeoStatus');
        var imagesEl = document.getElementById('svcCinemaImages');
        var previewImg = document.getElementById('svcCinemaImgPreview');
        var statusEl = document.getElementById('svcCinemaImgStatus');
        var openAddBtn = document.getElementById('svcOpenAddCinemaBtn');
        var closeBtn = document.getElementById('svcCloseCinemaModalBtn');
        var cancelBtn = document.getElementById('svcCancelCinemaModalBtn');

        function setGeoStatus(msg, color) {
            if (!geoStatus) return;
            geoStatus.textContent = msg || '';
            geoStatus.style.color = color || '#9ca3af';
        }

        function parseCoordsFromText(text) {
            if (!text) return null;
            var s = String(text).trim();
            var m = s.match(/@(-?\d+(?:\.\d+)?),\s*(-?\d+(?:\.\d+)?)/)
                || s.match(/!3d(-?\d+(?:\.\d+)?)!4d(-?\d+(?:\.\d+)?)/)
                || s.match(/[?&](?:q|ll)=(-?\d+(?:\.\d+)?),\s*(-?\d+(?:\.\d+)?)/)
                || s.match(/^\s*(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)\s*$/);
            if (!m) return null;
            var latVal = parseFloat(m[1]);
            var lngVal = parseFloat(m[2]);
            if (isNaN(latVal) || isNaN(lngVal) || latVal < -90 || latVal > 90 || lngVal < -180 || lngVal > 180) {
                return null;
            }
            return { lat: latVal.toFixed(6), lng: lngVal.toFixed(6) };
        }

        function applyExtractedCoords(rawText) {
            var coords = parseCoordsFromText(rawText);
            if (!coords) return false;
            lat.value = coords.lat;
            lng.value = coords.lng;
            setGeoStatus(
                (isEn() ? 'Extracted coordinates: ' : '\u0110\u00e3 t\u00e1ch t\u1ecda \u0111\u1ed9: ') + coords.lat + ', ' + coords.lng,
                '#34d399'
            );
            return true;
        }

        if (mapQuery) {
            mapQuery.addEventListener('input', function () {
                applyExtractedCoords(mapQuery.value);
            });
            mapQuery.addEventListener('paste', function (e) {
                var pasted = e.clipboardData ? e.clipboardData.getData('text') : '';
                if (pasted) {
                    setTimeout(function () { applyExtractedCoords(mapQuery.value); }, 0);
                }
            });
        }
        if (lat) {
            lat.addEventListener('paste', function (e) {
                var pasted = e.clipboardData ? e.clipboardData.getData('text') : '';
                if (pasted && applyExtractedCoords(pasted)) {
                    e.preventDefault();
                }
            });
        }
        if (findCoordsBtn) {
            findCoordsBtn.addEventListener('click', function () {
                var qRaw = (mapQuery && mapQuery.value ? mapQuery.value.trim() : '');
                if (applyExtractedCoords(qRaw)) return;

                var query = qRaw
                    || [addressVi.value.trim(), cityVi.value.trim()].filter(Boolean).join(', ')
                    || [nameVi.value.trim(), cityVi.value.trim()].filter(Boolean).join(', ');
                if (!query) {
                    setGeoStatus(
                        isEn()
                            ? 'Please enter an address, cinema name, or Google Maps query first.'
                            : 'Vui l\u00f2ng nh\u1eadp \u0111\u1ecba ch\u1ec9, t\u00ean r\u1ea1p ho\u1eb7c t\u1eeb kh\u00f3a Google Maps tr\u01b0\u1edbc.',
                        '#f87171'
                    );
                    return;
                }

                findCoordsBtn.disabled = true;
                setGeoStatus(isEn() ? 'Searching coordinates...' : '\u0110ang t\u00ecm t\u1ecda \u0111\u1ed9...', '#fbbf24');
                fetch('https://nominatim.openstreetmap.org/search?format=json&limit=1&q=' + encodeURIComponent(query), {
                    headers: { 'Accept': 'application/json' }
                }).then(function (res) {
                    if (!res.ok) throw new Error('HTTP ' + res.status);
                    return res.json();
                }).then(function (rows) {
                    if (!Array.isArray(rows) || !rows.length) {
                        setGeoStatus(
                            isEn()
                                ? 'Location not found. Try a shorter query (e.g., "Times City Hanoi") or paste a Google Maps URL.'
                                : 'Kh\u00f4ng t\u00ecm th\u1ea5y v\u1ecb tr\u00ed. H\u00e3y th\u1eed t\u1eeb kh\u00f3a ng\u1eafn h\u01a1n (VD: "Times City H\u00e0 N\u1ed9i") ho\u1eb7c d\u00e1n link Google Maps.',
                            '#f87171'
                        );
                        return;
                    }
                    var item = rows[0];
                    var latNum = parseFloat(item.lat);
                    var lngNum = parseFloat(item.lon);
                    if (isNaN(latNum) || isNaN(lngNum)) throw new Error('Invalid coords');
                    lat.value = latNum.toFixed(6);
                    lng.value = lngNum.toFixed(6);
                    setGeoStatus(
                        (isEn() ? 'Found: ' : '\u0110\u00e3 t\u00ecm th\u1ea5y: ') + (item.display_name || (lat.value + ', ' + lng.value)),
                        '#34d399'
                    );
                }).catch(function () {
                    setGeoStatus(
                        isEn()
                            ? 'Could not reach geocoding service. You can paste a Google Maps link or lat, lng directly.'
                            : 'Kh\u00f4ng k\u1ebft n\u1ed1i \u0111\u01b0\u1ee3c d\u1ecbch v\u1ee5 \u0111\u1ecbnh v\u1ecb. B\u1ea1n c\u00f3 th\u1ec3 d\u00e1n tr\u1ef1c ti\u1ebfp link Google Maps ho\u1eb7c c\u1eb7p s\u1ed1 v\u0129 \u0111\u1ed9, kinh \u0111\u1ed9.',
                        '#f87171'
                    );
                }).finally(function () {
                    findCoordsBtn.disabled = false;
                });
            });
        }

        function validateAndPreviewImages() {
            var raw = (imagesEl.value || '').trim();
            var lines = raw ? raw.split(/\r?\n/).map(function (s) { return s.trim(); }).filter(Boolean) : [];
            var en = isEn();
            for (var i = 0; i < lines.length; i++) {
                if (!/^https?:\/\/.+/i.test(lines[i]) || isYouTubeUrl(lines[i])) {
                    previewImg.style.display = 'none';
                    statusEl.style.color = '#f87171';
                    statusEl.textContent = en
                        ? 'Each image URL must start with http(s):// and not be a YouTube link.'
                        : 'M\u1ed7i URL \u1ea3nh ph\u1ea3i b\u1eaft \u0111\u1ea7u b\u1eb1ng http(s):// v\u00e0 kh\u00f4ng d\u00f9ng link YouTube.';
                    return false;
                }
            }
            if (!lines.length) {
                previewImg.style.display = 'none';
                statusEl.textContent = '';
                return true;
            }
            previewImg.src = lines[0];
            previewImg.style.display = 'block';
            statusEl.style.color = '#9ca3af';
            statusEl.textContent = en
                ? ('Previewing 1/' + lines.length + ' image(s)')
                : ('\u0110ang xem tr\u01b0\u1edbc \u1ea3nh 1/' + lines.length);
            return true;
        }

        if (imagesEl) {
            imagesEl.addEventListener('input', validateAndPreviewImages);
        }

        function openAdd() {
            actionEl.value = 'add';
            idEl.value = '';
            form.reset();
            hotline.value = '1900 6017';
            lat.value = '21.028500';
            lng.value = '105.854200';
            if (titleEl) {
                titleEl.setAttribute('data-i18n', 'admin.addCinemaBtn');
                titleEl.textContent = isEn() ? 'Add Cinema Complex' : 'Th\u00eam C\u1ee5m R\u1ea1p M\u1edbi';
            }
            validateAndPreviewImages();
            setGeoStatus('', '#9ca3af');
            modal.classList.add('open');
        }

        function openEdit(btn) {
            actionEl.value = 'edit';
            idEl.value = btn.getAttribute('data-cinema-id') || '';
            cityVi.value = btn.getAttribute('data-city-vi') || '';
            cityEn.value = btn.getAttribute('data-city-en') || '';
            nameVi.value = btn.getAttribute('data-name-vi') || '';
            nameEn.value = btn.getAttribute('data-name-en') || '';
            addressVi.value = btn.getAttribute('data-address-vi') || '';
            addressEn.value = btn.getAttribute('data-address-en') || '';
            hotline.value = btn.getAttribute('data-hotline') || '1900 6017';
            fax.value = btn.getAttribute('data-fax') || '';
            lat.value = btn.getAttribute('data-lat') || '21.028500';
            lng.value = btn.getAttribute('data-lng') || '105.854200';
            mapQuery.value = btn.getAttribute('data-map-query') || '';
            imagesEl.value = btn.getAttribute('data-image-urls') || '';
            if (titleEl) {
                titleEl.setAttribute('data-i18n', 'admin.editCinemaTitle');
                titleEl.textContent = isEn() ? 'Edit Cinema Complex' : 'Ch\u1ec9nh S\u1eeda C\u1ee5m R\u1ea1p';
            }
            validateAndPreviewImages();
            setGeoStatus('', '#9ca3af');
            modal.classList.add('open');
        }

        function closeModal() {
            modal.classList.remove('open');
        }

        if (openAddBtn) openAddBtn.addEventListener('click', openAdd);
        document.querySelectorAll('.svc-open-edit-cinema-btn').forEach(function (btn) {
            btn.addEventListener('click', function () { openEdit(btn); });
        });
        if (closeBtn) closeBtn.addEventListener('click', closeModal);
        if (cancelBtn) cancelBtn.addEventListener('click', closeModal);
        modal.addEventListener('click', function (e) {
            if (e.target === modal) closeModal();
        });
        form.addEventListener('submit', function (e) {
            if (!validateAndPreviewImages()) {
                e.preventDefault();
                imagesEl.focus();
            }
        });
    }

    function setupSidebarGroups() {
        var STORAGE_KEY = 'svc_admin_nav_groups';
        var saved = {};
        try {
            saved = JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}') || {};
        } catch (e) {
            saved = {};
        }

        document.querySelectorAll('.svc-admin-nav-group').forEach(function (group, idx) {
            var btn = group.querySelector('.svc-admin-nav-group-btn');
            if (!btn) return;
            var labelEl = btn.querySelector('[data-i18n]');
            var key = (labelEl && labelEl.getAttribute('data-i18n')) || ('group_' + idx);

            if (Object.prototype.hasOwnProperty.call(saved, key)) {
                var shouldOpen = saved[key] === true || group.classList.contains('has-active');
                group.classList.toggle('open', shouldOpen);
                btn.setAttribute('aria-expanded', shouldOpen ? 'true' : 'false');
            }

            btn.addEventListener('click', function () {
                var isOpen = group.classList.toggle('open');
                btn.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
                saved[key] = isOpen;
                try {
                    localStorage.setItem(STORAGE_KEY, JSON.stringify(saved));
                } catch (e) {}
            });
        });
    }

    function setupShowtimeEditModal() {
        var modal = document.getElementById('svcEditShowtimeModal');
        if (!modal) return;
        var idEl = document.getElementById('svcEditShowtimeId');
        var movieEl = document.getElementById('svcEditShowtimeMovieId');
        var roomEl = document.getElementById('svcEditShowtimeRoomId');
        var dateEl = document.getElementById('svcEditShowtimeDate');
        var startEl = document.getElementById('svcEditShowtimeStart');
        var priceEl = document.getElementById('svcEditShowtimePrice');
        var closeBtn = document.getElementById('svcCloseShowtimeModalBtn');
        var cancelBtn = document.getElementById('svcCancelShowtimeModalBtn');

        function closeModal() {
            modal.classList.remove('open');
        }

        function clampPad(raw, max) {
            var n = parseInt(raw, 10);
            if (isNaN(n)) n = 0;
            if (n < 0) n = 0;
            if (n > max) n = max;
            return String(n).padStart(2, '0');
        }

        function syncTimePair(targetId) {
            var hidden = document.getElementById(targetId);
            var hEl = document.querySelector('.svc-time-hour[data-target="' + targetId + '"]');
            var mEl = document.querySelector('.svc-time-min[data-target="' + targetId + '"]');
            if (hidden && hEl && mEl) {
                var hh = clampPad(hEl.value, 23);
                var mm = clampPad(mEl.value, 59);
                hEl.value = hh;
                mEl.value = mm;
                hidden.value = hh + ':' + mm;
            }
        }

        document.querySelectorAll('.svc-time-wheel').forEach(function (inp) {
            var max = inp.classList.contains('svc-time-hour') ? 23 : 59;
            var targetId = inp.getAttribute('data-target');
            inp.addEventListener('wheel', function (e) {
                e.preventDefault();
                var cur = parseInt(inp.value, 10);
                if (isNaN(cur)) cur = 0;
                var delta = e.deltaY < 0 ? 1 : -1;
                var next = (cur + delta + (max + 1)) % (max + 1);
                inp.value = String(next).padStart(2, '0');
                syncTimePair(targetId);
            }, { passive: false });
            inp.addEventListener('change', function () {
                syncTimePair(targetId);
            });
            inp.addEventListener('blur', function () {
                syncTimePair(targetId);
            });
        });

        document.querySelectorAll('.svc-open-edit-showtime-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                idEl.value = btn.getAttribute('data-showtime-id') || '';
                movieEl.value = btn.getAttribute('data-movie-id') || '';
                roomEl.value = btn.getAttribute('data-room-id') || '';
                var rawDate = (btn.getAttribute('data-show-date') || '').trim();
                var mDate = rawDate.match(/^(\d{4})-(\d{2})-(\d{2})$/);
                dateEl.value = mDate ? (mDate[3] + '/' + mDate[2] + '/' + mDate[1]) : rawDate;
                if (dateEl._flatpickr) {
                    if (dateEl.value) dateEl._flatpickr.setDate(dateEl.value, false, 'd/m/Y');
                    else dateEl._flatpickr.clear();
                }
                var rawTime = (btn.getAttribute('data-start-time') || '19:30').trim();
                var tParts = rawTime.split(':');
                var hh = clampPad(tParts[0] || '19', 23);
                var mm = clampPad(tParts[1] || '30', 59);
                var hEl = document.getElementById('svcEditShowtimeHour');
                var mEl = document.getElementById('svcEditShowtimeMin');
                if (hEl) hEl.value = hh;
                if (mEl) mEl.value = mm;
                startEl.value = hh + ':' + mm;
                priceEl.value = Math.round(parseFloat(btn.getAttribute('data-base-price') || '0')) || '';
                modal.classList.add('open');
            });
        });

        if (closeBtn) closeBtn.addEventListener('click', closeModal);
        if (cancelBtn) cancelBtn.addEventListener('click', closeModal);
        modal.addEventListener('click', function (e) {
            if (e.target === modal) closeModal();
        });
    }

    function setupCleanPostNavigation() {
        var base = ctx();
        var adminPrefix = base + '/admin/';
        var staffPrefix = base + '/staff/';

        function isManagedPath(pathname) {
            return pathname.indexOf(adminPrefix) === 0 || pathname.indexOf(staffPrefix) === 0;
        }

        function submitPostNav(pathname, entries, target) {
            var form = document.createElement('form');
            form.method = 'POST';
            form.action = pathname;
            form.style.display = 'none';
            if (target) form.target = target;

            var navFlag = document.createElement('input');
            navFlag.type = 'hidden';
            navFlag.name = '_nav';
            navFlag.value = '1';
            form.appendChild(navFlag);

            entries.forEach(function (pair) {
                if (typeof pair[1] !== 'string') return;
                var inp = document.createElement('input');
                inp.type = 'hidden';
                inp.name = pair[0];
                inp.value = pair[1];
                form.appendChild(inp);
            });

            document.body.appendChild(form);
            form.submit();
            if (target === '_blank') {
                setTimeout(function () {
                    if (form.parentNode) form.parentNode.removeChild(form);
                }, 1000);
            }
        }

        document.addEventListener('click', function (e) {
            if (e.defaultPrevented || e.button !== 0 || e.ctrlKey || e.metaKey || e.shiftKey || e.altKey) return;
            var link = e.target.closest('a[href]');
            if (!link || link.classList.contains('disabled')) return;
            var rawHref = link.getAttribute('href') || '';
            if (!rawHref || rawHref.charAt(0) === '#') return;
            var url;
            try {
                url = new URL(link.href, window.location.origin);
            } catch (err) {
                return;
            }
            if (url.origin !== window.location.origin || !url.search || !isManagedPath(url.pathname)) return;
            e.preventDefault();
            submitPostNav(url.pathname, Array.from(url.searchParams.entries()), link.getAttribute('target'));
        });

        document.addEventListener('submit', function (e) {
            var form = e.target;
            if (!form || form.tagName !== 'FORM') return;
            var method = (form.getAttribute('method') || 'get').toLowerCase();
            if (method !== 'get') return;
            var url;
            try {
                url = new URL(form.getAttribute('action') || window.location.href, window.location.origin);
            } catch (err) {
                return;
            }
            if (url.origin !== window.location.origin || !isManagedPath(url.pathname)) return;
            e.preventDefault();
            var entries = [];
            url.searchParams.forEach(function (v, k) {
                entries.push([k, v]);
            });
            new FormData(form).forEach(function (v, k) {
                entries.push([k, v]);
            });
            submitPostNav(url.pathname, entries, form.getAttribute('target'));
        });
    }

    function setupCheckedRadioContainers() {
        const selectors = ['.svc-theme-preset-card', '.svc-pos-pm-pill'];
        function syncAll() {
            selectors.forEach(function (sel) {
                document.querySelectorAll(sel).forEach(function (label) {
                    const input = label.querySelector('input[type="radio"]');
                    label.classList.toggle('is-checked', Boolean(input && input.checked));
                });
            });
        }
        syncAll();
        document.addEventListener('change', function (e) {
            if (e.target && e.target.matches('input[type="radio"]')) {
                syncAll();
            }
        });
    }

    function setupDmyDatePickers() {
        if (typeof flatpickr === 'undefined') return;
        document.querySelectorAll('.svc-dmy-picker').forEach(function (el) {
            if (el._flatpickr) return;
            flatpickr(el, {
                dateFormat: 'd/m/Y',
                allowInput: true,
                disableMobile: true
            });
        });
    }

    function setupStaffComboPos() {
        const grid = document.getElementById('svcStaffComboGrid');
        const form = document.getElementById('svcStaffComboForm');
        if (!grid || !form) return;

        const dataInput = document.getElementById('svcStaffComboData');
        const summaryText = document.getElementById('svcStaffComboSummaryText');
        const totalText = document.getElementById('svcStaffComboTotalText');
        const submitBtn = document.getElementById('svcStaffComboSubmitBtn');
        const comboQty = new Map();
        const MAX_QTY = 8;

        function syncComboSummary() {
            const entries = [];
            const labels = [];
            let grandTotal = 0;

            grid.querySelectorAll('.svc-pos-combo-item').forEach(function (card) {
                const cid = card.getAttribute('data-combo-id');
                const price = Number(card.getAttribute('data-price') || 0);
                const qty = comboQty.get(cid) || 0;
                if (qty > 0) {
                    const name = isEn()
                        ? (card.getAttribute('data-name-en') || '')
                        : (card.getAttribute('data-name-vi') || '');
                    grandTotal += price * qty;
                    entries.push(cid + ':' + qty);
                    labels.push(name + ' x' + qty);
                }
            });

            if (dataInput) dataInput.value = entries.join(',');
            if (summaryText) summaryText.textContent = labels.length ? labels.join(', ') : '--';
            if (totalText) totalText.textContent = Math.round(grandTotal).toLocaleString('en-US') + '\u0111';
            if (submitBtn) submitBtn.disabled = entries.length === 0;
            return grandTotal;
        }

        grid.addEventListener('click', function (e) {
            const minusBtn = e.target.closest('.svc-combo-minus');
            const plusBtn = e.target.closest('.svc-combo-plus');
            if (!minusBtn && !plusBtn) return;
            const card = e.target.closest('.svc-pos-combo-item');
            if (!card) return;
            const cid = card.getAttribute('data-combo-id');
            const qtyEl = card.querySelector('.svc-combo-qty');
            let qty = comboQty.get(cid) || 0;
            if (plusBtn && qty < MAX_QTY) qty++;
            if (minusBtn && qty > 0) qty--;
            comboQty.set(cid, qty);
            if (qtyEl) qtyEl.textContent = String(qty);
            card.classList.toggle('has-qty', qty > 0);
            syncComboSummary();
        });

        const qrModal = document.getElementById('svcPosQrModal');
        if (qrModal) {
            const qrCloseBtn = document.getElementById('svcPosQrCloseBtn');
            const qrCancelBtn = document.getElementById('svcPosQrCancelBtn');
            const qrConfirmBtn = document.getElementById('svcPosQrConfirmBtn');
            const qrTableBody = document.getElementById('svcPosQrTableBody');
            const qrImg = document.getElementById('svcPosQrImg');
            const qrBadgeLogo = document.getElementById('svcPosQrBadgeLogo');
            const qrBadgeName = document.getElementById('svcPosQrBadgeName');
            const qrCountdown = document.getElementById('svcPosQrCountdown');
            const qrAmountEl = document.getElementById('svcPosQrAmount');
            const qrNoteEl = document.getElementById('svcPosQrNote');
            const qrChannelBtns = Array.from(qrModal.querySelectorAll('.svc-pos-qr-ch-btn'));

            let qrConfirmed = false;
            let activeChannel = 'VietQR';
            let countdownTimer = null;
            let currentGrandTotal = 0;

            function stopQrTimer() {
                if (countdownTimer) {
                    clearInterval(countdownTimer);
                    countdownTimer = null;
                }
            }

            function startQrTimer() {
                stopQrTimer();
                let secs = 600;
                function renderTick() {
                    const m = String(Math.floor(secs / 60)).padStart(2, '0');
                    const s = String(secs % 60).padStart(2, '0');
                    if (qrCountdown) qrCountdown.textContent = m + ':' + s;
                }
                renderTick();
                countdownTimer = setInterval(function () {
                    if (secs > 0) {
                        secs--;
                        renderTick();
                    } else {
                        stopQrTimer();
                    }
                }, 1000);
            }

            function refreshQrCodeImage() {
                const note = 'SVC COMBO [' + activeChannel + ']';
                if (qrNoteEl) qrNoteEl.textContent = note;
                if (qrImg) {
                    const payload = 'SVC|' + activeChannel + '|AMOUNT=' + Math.round(currentGrandTotal) + '|' + note;
                    qrImg.src = 'https://api.qrserver.com/v1/create-qr-code/?size=220x220&data=' + encodeURIComponent(payload);
                }
            }

            function closeQrModal() {
                stopQrTimer();
                qrModal.classList.remove('open');
                qrModal.setAttribute('aria-hidden', 'true');
            }

            qrChannelBtns.forEach(function (chBtn) {
                chBtn.addEventListener('click', function () {
                    qrChannelBtns.forEach(function (b) { b.classList.remove('active'); });
                    chBtn.classList.add('active');
                    activeChannel = chBtn.getAttribute('data-channel') || 'VietQR';
                    const logo = chBtn.getAttribute('data-logo') || '';
                    if (qrBadgeLogo && logo) qrBadgeLogo.src = logo;
                    if (qrBadgeName) qrBadgeName.textContent = activeChannel;
                    refreshQrCodeImage();
                });
            });

            if (qrCloseBtn) qrCloseBtn.addEventListener('click', closeQrModal);
            if (qrCancelBtn) qrCancelBtn.addEventListener('click', closeQrModal);
            qrModal.addEventListener('click', function (e) {
                if (e.target === qrModal) closeQrModal();
            });

            if (qrConfirmBtn) {
                qrConfirmBtn.addEventListener('click', function () {
                    qrConfirmed = true;
                    closeQrModal();
                    form.submit();
                });
            }

            form.addEventListener('submit', function (e) {
                if (qrConfirmed) return;
                const pmRadio = form.querySelector('input[name="paymentMethod"]:checked');
                const pm = pmRadio ? pmRadio.value : 'COUNTER_CASH';
                if (pm !== 'COUNTER_QR') return;

                e.preventDefault();
                currentGrandTotal = syncComboSummary();
                if (currentGrandTotal <= 0) return;

                if (qrTableBody) {
                    qrTableBody.innerHTML = '';
                    grid.querySelectorAll('.svc-pos-combo-item').forEach(function (card) {
                        const cid = card.getAttribute('data-combo-id');
                        const price = Number(card.getAttribute('data-price') || 0);
                        const qty = comboQty.get(cid) || 0;
                        if (qty > 0) {
                            const name = isEn()
                                ? (card.getAttribute('data-name-en') || '')
                                : (card.getAttribute('data-name-vi') || '');
                            const tr = document.createElement('tr');
                            const td1 = document.createElement('td');
                            td1.textContent = name;
                            const td2 = document.createElement('td');
                            td2.className = 'svc-col-center';
                            td2.textContent = String(qty);
                            const td3 = document.createElement('td');
                            td3.className = 'svc-col-right';
                            td3.textContent = Math.round(price * qty).toLocaleString('en-US') + '\u0111';
                            tr.appendChild(td1);
                            tr.appendChild(td2);
                            tr.appendChild(td3);
                            qrTableBody.appendChild(tr);
                        }
                    });
                }

                if (qrAmountEl) qrAmountEl.textContent = Math.round(currentGrandTotal).toLocaleString('en-US') + '\u0111';
                refreshQrCodeImage();
                startQrTimer();
                qrModal.classList.add('open');
                qrModal.setAttribute('aria-hidden', 'false');
            });
        }
    }

    function safeInit(fn) {
        try {
            fn();
        } catch (err) {
            if (window.console && console.error) console.error(err);
        }
    }

    document.addEventListener('DOMContentLoaded', function () {
        safeInit(setupUserMenu);
        safeInit(setupSidebarDrawer);
        safeInit(setupSidebarGroups);
        safeInit(setupCleanPostNavigation);
        safeInit(setupDmyDatePickers);
        safeInit(setupConfirmForms);
        safeInit(setupPendingCountdowns);
        safeInit(setupRoomModal);
        safeInit(setupRoomSeatEditor);
        safeInit(setupCinemaModal);
        safeInit(setupShowtimeFormToggle);
        safeInit(setupShowtimeEditModal);
        safeInit(setupPosSeatMap);
        safeInit(setupStaffComboPos);
        safeInit(setupCheckedRadioContainers);
        safeInit(setupStaffQrScanner);
        safeInit(setupMovieForm);
        safeInit(setupComboModal);
        safeInit(setupPricingModal);
        safeInit(setupWordEditModal);
        safeInit(setupSettingsThemeForm);
        safeInit(setupFaqModal);
        safeInit(setupInfoPageModal);
    });
})();
