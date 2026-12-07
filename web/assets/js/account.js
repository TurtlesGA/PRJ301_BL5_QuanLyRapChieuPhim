(function () {
    'use strict';

    const ctx = () => (typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '');

    function msg(key, viFallback) {
        if (window.SVCI18n && typeof window.SVCI18n.t === 'function') {
            return window.SVCI18n.t(key, viFallback);
        }
        return viFallback;
    }

    function showAlert(id, message, type) {
        const el = document.getElementById(id);
        if (!el) return;
        if (!message) {
            el.className = 'svc-auth-alert';
            el.textContent = '';
            return;
        }
        el.className = 'svc-auth-alert ' + type;
        el.textContent = message;
    }

    async function postForm(url, formData) {
        const body = new URLSearchParams(formData);
        const res = await fetch(ctx() + url, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8',
                'X-Requested-With': 'XMLHttpRequest'
            },
            body: body.toString()
        });
        return res.json();
    }

    function setupFullNameEdit() {
        const form = document.getElementById('svcProfileForm');
        const editBtn = document.getElementById('svcEditFullNameBtn');
        const disp = document.getElementById('svcDisplayFullName');
        const inp = document.getElementById('svcInputFullName');
        const saveBar = document.getElementById('svcProfileSaveBar');
        const cancelBtn = document.getElementById('svcCancelEditBtn');
        if (!form || !editBtn || !disp || !inp) return;

        function closeEdit() {
            disp.style.display = 'inline';
            inp.style.display = 'none';
            if (saveBar) saveBar.style.display = 'none';
        }

        editBtn.addEventListener('click', () => {
            showAlert('svcProfileAlert', '', '');
            disp.style.display = 'none';
            inp.style.display = 'block';
            inp.focus();
            if (saveBar) saveBar.style.display = 'flex';
        });

        if (cancelBtn) {
            cancelBtn.addEventListener('click', () => {
                inp.value = disp.textContent.trim();
                closeEdit();
                showAlert('svcProfileAlert', '', '');
            });
        }

        form.addEventListener('submit', async (e) => {
            e.preventDefault();
            const fullName = (inp.value || '').trim();
            if (!fullName) {
                showAlert('svcProfileAlert', msg('common.requiredFullName', 'Th\u00f4ng tin b\u1eaft bu\u1ed9c ph\u1ea3i c\u00f3! Kh\u00f4ng \u0111\u01b0\u1ee3c \u0111\u1ec3 tr\u1ed1ng H\u1ecd v\u00e0 t\u00ean.'), 'error');
                return;
            }
            try {
                const data = await postForm('/account/update-profile', new FormData(form));
                if (data.success) {
                    disp.textContent = data.fullName;
                    closeEdit();
                    showAlert('svcProfileAlert', data.message, 'success');
                } else {
                    showAlert('svcProfileAlert', data.message, 'error');
                }
            } catch (err) {
                showAlert('svcProfileAlert', msg('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'), 'error');
            }
        });
    }

    function setupSubModal(options) {
        const modal = document.getElementById(options.modalId);
        const openBtn = document.getElementById(options.openBtnId);
        const closeBtn = document.getElementById(options.closeBtnId);
        const form = document.getElementById(options.formId);
        if (!modal || !form) return;

        function closeModal() {
            modal.classList.remove('open');
        }

        if (openBtn) {
            openBtn.addEventListener('click', () => {
                showAlert(options.alertId, '', '');
                form.reset();
                modal.classList.add('open');
            });
        }
        if (closeBtn) closeBtn.addEventListener('click', closeModal);
        modal.addEventListener('click', (e) => {
            if (e.target === modal) closeModal();
        });

        form.addEventListener('submit', async (e) => {
            e.preventDefault();
            const inputs = Array.from(form.querySelectorAll('input'));
            if (inputs.some(i => !(i.value || '').trim())) {
                showAlert(options.alertId, msg('common.requiredFields', 'Th\u00f4ng tin b\u1eaft bu\u1ed9c ph\u1ea3i c\u00f3! Vui l\u00f2ng \u0111i\u1ec1n \u0111\u1ea7y \u0111\u1ee7 t\u1ea5t c\u1ea3 c\u00e1c tr\u01b0\u1eddng.'), 'error');
                return;
            }
            try {
                const data = await postForm(options.endpoint, new FormData(form));
                if (data.success) {
                    if (options.onSuccess) options.onSuccess(data);
                    form.reset();
                    closeModal();
                    showAlert('svcProfileAlert', data.message, 'success');
                } else {
                    showAlert(options.alertId, data.message, 'error');
                }
            } catch (err) {
                showAlert(options.alertId, msg('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'), 'error');
            }
        });
    }

    function setupPasswordModal() {
        const modal = document.getElementById('svcPasswordModal');
        const openBtn = document.getElementById('svcOpenPwdModalBtn');
        const closeBtn = document.getElementById('svcPwdCloseBtn');
        const goForgotBtn = document.getElementById('svcGoForgotFromPwdBtn');
        if (!modal) return;

        function switchPane(name) {
            modal.querySelectorAll('.svc-pwd-pane').forEach(p => {
                p.style.display = p.getAttribute('data-pwd-pane') === name ? 'block' : 'none';
            });
            ['svcChangePwdAlert', 'svcAccForgotAlert1', 'svcAccForgotAlert2'].forEach(id => showAlert(id, '', ''));
        }

        function closeModal() {
            modal.classList.remove('open');
        }

        if (openBtn) {
            openBtn.addEventListener('click', () => {
                switchPane('change');
                modal.classList.add('open');
            });
        }
        if (closeBtn) closeBtn.addEventListener('click', closeModal);
        if (goForgotBtn) goForgotBtn.addEventListener('click', () => switchPane('forgot-1'));

        modal.querySelectorAll('[data-pwd-switch]').forEach(btn => {
            btn.addEventListener('click', () => switchPane(btn.getAttribute('data-pwd-switch')));
        });

        modal.addEventListener('click', (e) => {
            if (e.target === modal) closeModal();
        });

        function handleLogoutRedirect(alertId, message) {
            showAlert(alertId, message, 'success');
            setTimeout(() => {
                window.location.href = ctx() + '/StarlightViewCinemaPRJ301?openLogin=1';
            }, 900);
        }

        const changeForm = document.getElementById('svcChangePwdForm');
        if (changeForm) {
            changeForm.addEventListener('submit', async (e) => {
                e.preventDefault();
                try {
                    const data = await postForm('/account/change-password', new FormData(changeForm));
                    if (data.success && data.logout) {
                        changeForm.reset();
                        handleLogoutRedirect('svcChangePwdAlert', data.message);
                    } else {
                        showAlert('svcChangePwdAlert', data.message, 'error');
                    }
                } catch (err) {
                    showAlert('svcChangePwdAlert', msg('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'), 'error');
                }
            });
        }

        const forgot1 = document.getElementById('svcAccForgotStep1Form');
        if (forgot1) {
            forgot1.addEventListener('submit', async (e) => {
                e.preventDefault();
                try {
                    const data = await postForm('/account/forgot-password', new FormData(forgot1));
                    if (data.success && data.step === 2) {
                        document.getElementById('svcAccResetEmail').textContent = data.email;
                        document.getElementById('svcAccOtpCode').textContent = data.otp;
                        switchPane('forgot-2');
                    } else {
                        showAlert('svcAccForgotAlert1', data.message, 'error');
                    }
                } catch (err) {
                    showAlert('svcAccForgotAlert1', msg('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'), 'error');
                }
            });
        }

        const forgot2 = document.getElementById('svcAccForgotStep2Form');
        if (forgot2) {
            forgot2.addEventListener('submit', async (e) => {
                e.preventDefault();
                try {
                    const data = await postForm('/account/forgot-password', new FormData(forgot2));
                    if (data.success && data.logout) {
                        forgot2.reset();
                        handleLogoutRedirect('svcAccForgotAlert2', data.message);
                    } else {
                        showAlert('svcAccForgotAlert2', data.message, 'error');
                    }
                } catch (err) {
                    showAlert('svcAccForgotAlert2', msg('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'), 'error');
                }
            });
        }

        const changeEmailBtn = document.getElementById('svcAccChangeEmailBtn');
        if (changeEmailBtn) {
            changeEmailBtn.addEventListener('click', async () => {
                const fd = new FormData();
                fd.append('step', 'reset');
                await postForm('/account/forgot-password', fd);
                switchPane('forgot-1');
            });
        }
    }

    function setupTransactionFilters() {
        const filterBtns = document.querySelectorAll('.svc-tx-filter-btn');
        const rows = document.querySelectorAll('.svc-tx-table tbody tr');
        if (!filterBtns.length) return;

        filterBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                filterBtns.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
                const cat = btn.getAttribute('data-tx-filter');
                rows.forEach(r => {
                    r.style.display = (cat === 'ALL' || r.getAttribute('data-tx-cat') === cat) ? '' : 'none';
                });
            });
        });
    }

    function setupTicketCancelConfirm() {
        const forms = document.querySelectorAll('.svc-cancel-ticket-form');
        if (!forms.length) return;

        forms.forEach((form) => {
            form.addEventListener('submit', (e) => {
                e.preventDefault();
                const code = form.getAttribute('data-booking-code') || '';
                const title = msg('tickets.cancelConfirmTitle', 'X\u00e1c nh\u1eadn h\u1ee7y v\u00e9?');
                const rawText = msg(
                    'tickets.cancelConfirmText',
                    'B\u1ea1n c\u00f3 ch\u1eafc ch\u1eafn mu\u1ed1n h\u1ee7y \u0111\u01a1n v\u00e9 {code}? Gh\u1ebf s\u1ebd \u0111\u01b0\u1ee3c gi\u1ea3i ph\u00f3ng ngay l\u1eadp t\u1ee9c.'
                );
                const text = rawText.replace('{code}', code ? '#' + code : '');
                const confirmText = msg('tickets.cancelConfirmYes', '\u0110\u1ed3ng \u00fd h\u1ee7y v\u00e9');
                const cancelText = msg('tickets.cancelConfirmNo', 'Gi\u1eef l\u1ea1i v\u00e9');

                if (typeof window.Swal !== 'undefined') {
                    window.Swal.fire({
                        icon: 'warning',
                        title: title,
                        text: text,
                        showCancelButton: true,
                        confirmButtonText: confirmText,
                        cancelButtonText: cancelText,
                        confirmButtonColor: '#e11d48',
                        cancelButtonColor: '#374151',
                        background: '#141824',
                        color: '#f3f4f6',
                        reverseButtons: true
                    }).then((result) => {
                        if (result.isConfirmed) {
                            form.submit();
                        }
                    });
                } else if (window.confirm(text)) {
                    form.submit();
                }
            });
        });
    }

    function setupPendingTimers() {
        const nodes = document.querySelectorAll('[data-pending-expires]');
        if (!nodes.length) return;

        function tick() {
            const now = Date.now();
            nodes.forEach((el) => {
                const exp = Number(el.getAttribute('data-pending-expires') || 0);
                if (!exp) return;
                const diffSec = Math.max(0, Math.floor((exp - now) / 1000));
                const m = String(Math.floor(diffSec / 60)).padStart(2, '0');
                const s = String(diffSec % 60).padStart(2, '0');
                el.textContent = m + ':' + s;
            });
        }

        tick();
        setInterval(tick, 1000);
    }

    document.addEventListener('DOMContentLoaded', () => {
        setupFullNameEdit();

        setupSubModal({
            modalId: 'svcEmailModal',
            openBtnId: 'svcOpenEmailModalBtn',
            closeBtnId: 'svcEmailCloseBtn',
            formId: 'svcChangeEmailForm',
            alertId: 'svcChangeEmailAlert',
            endpoint: '/account/change-email',
            onSuccess: (data) => {
                const el = document.getElementById('svcDisplayEmail');
                if (el && data.maskedEmail) el.textContent = data.maskedEmail;
            }
        });

        setupSubModal({
            modalId: 'svcPhoneModal',
            openBtnId: 'svcOpenPhoneModalBtn',
            closeBtnId: 'svcPhoneCloseBtn',
            formId: 'svcChangePhoneForm',
            alertId: 'svcChangePhoneAlert',
            endpoint: '/account/change-phone',
            onSuccess: (data) => {
                const el = document.getElementById('svcDisplayPhone');
                if (el && data.maskedPhone) el.textContent = data.maskedPhone;
            }
        });

        setupPasswordModal();
        setupTransactionFilters();
        setupTicketCancelConfirm();
        setupPendingTimers();
    });
})();
