(function () {
    'use strict';

    const ctx = () => (typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '');

    function getModal() {
        return document.getElementById('svcAuthModal');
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

    function switchPane(paneName) {
        document.querySelectorAll('.svc-auth-pane').forEach(p => {
            p.style.display = p.getAttribute('data-pane') === paneName ? 'block' : 'none';
        });
        ['svcLoginAlert', 'svcRegisterAlert', 'svcForgotAlert', 'svcForgotAlert2'].forEach(id => showAlert(id, '', ''));
    }

    function openAuthModal(paneName) {
        const modal = getModal();
        if (!modal) return;
        switchPane(paneName || 'login');
        modal.classList.add('open');
    }

    function closeAuthModal() {
        const modal = getModal();
        if (modal) modal.classList.remove('open');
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

    function setupDemoButtons() {
        document.querySelectorAll('.svc-demo-pill').forEach(btn => {
            btn.addEventListener('click', () => {
                const user = btn.getAttribute('data-demo-user');
                const pass = btn.getAttribute('data-demo-pass');
                const idInput = document.getElementById('svcLoginIdentifier');
                const pwInput = document.getElementById('svcLoginPassword');
                if (idInput) idInput.value = user || '';
                if (pwInput) pwInput.value = pass || '';
            });
        });
    }

    function setupForms() {
        const loginForm = document.getElementById('svcLoginForm');
        if (loginForm) {
            loginForm.addEventListener('submit', async (e) => {
                e.preventDefault();
                try {
                    const data = await postForm('/auth/login', new FormData(loginForm));
                    if (data.success) {
                        showAlert('svcLoginAlert', data.message, 'success');
                        const nextUrl = new URL(window.location.href);
                        nextUrl.searchParams.delete('openLogin');
                        setTimeout(() => { window.location.href = nextUrl.toString(); }, 450);
                    } else {
                        showAlert('svcLoginAlert', data.message, 'error');
                    }
                } catch (err) {
                    showAlert('svcLoginAlert', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.', 'error');
                }
            });
        }

        const regForm = document.getElementById('svcRegisterForm');
        if (regForm) {
            regForm.addEventListener('submit', async (e) => {
                e.preventDefault();
                try {
                    const data = await postForm('/auth/register', new FormData(regForm));
                    if (data.success) {
                        switchPane('login');
                        showAlert('svcLoginAlert', data.message, 'success');
                        regForm.reset();
                    } else {
                        showAlert('svcRegisterAlert', data.message, 'error');
                    }
                } catch (err) {
                    showAlert('svcRegisterAlert', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.', 'error');
                }
            });
        }

        const forgotStep1 = document.getElementById('svcForgotStep1Form');
        if (forgotStep1) {
            forgotStep1.addEventListener('submit', async (e) => {
                e.preventDefault();
                try {
                    const data = await postForm('/auth/forgot-password', new FormData(forgotStep1));
                    if (data.success && data.step === 2) {
                        document.getElementById('svcForgotEmailDisplay').textContent = data.email;
                        document.getElementById('svcOtpCodeDisplay').textContent = data.otp;
                        switchPane('forgot-2');
                    } else {
                        showAlert('svcForgotAlert', data.message, 'error');
                    }
                } catch (err) {
                    showAlert('svcForgotAlert', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.', 'error');
                }
            });
        }

        const forgotStep2 = document.getElementById('svcForgotStep2Form');
        if (forgotStep2) {
            forgotStep2.addEventListener('submit', async (e) => {
                e.preventDefault();
                try {
                    const data = await postForm('/auth/forgot-password', new FormData(forgotStep2));
                    if (data.success) {
                        switchPane('login');
                        showAlert('svcLoginAlert', data.message, 'success');
                        forgotStep2.reset();
                    } else {
                        showAlert('svcForgotAlert2', data.message, 'error');
                    }
                } catch (err) {
                    showAlert('svcForgotAlert2', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.', 'error');
                }
            });
        }

        const changeEmailBtn = document.getElementById('svcChangeEmailBtn');
        if (changeEmailBtn) {
            changeEmailBtn.addEventListener('click', async () => {
                const fd = new FormData();
                fd.append('step', 'reset');
                await postForm('/auth/forgot-password', fd);
                switchPane('forgot-1');
            });
        }
    }

    function setupUserDropdown() {
        const trigger = document.getElementById('svcUserMenuTrigger');
        const menu = document.getElementById('svcUserMenu');
        if (trigger && menu) {
            trigger.addEventListener('click', (e) => {
                e.stopPropagation();
                menu.classList.toggle('open');
            });
            document.addEventListener('click', (e) => {
                if (!menu.contains(e.target)) {
                    menu.classList.remove('open');
                }
            });
        }

        const logoutBtn = document.getElementById('svcLogoutBtn');
        if (logoutBtn) {
            logoutBtn.addEventListener('click', performLogout);
        }

        initMobileDrawer(performLogout);
    }

    async function performLogout() {
        await fetch(ctx() + '/auth/logout', {
            method: 'POST',
            headers: { 'X-Requested-With': 'XMLHttpRequest' }
        });
        window.location.reload();
    }

    function initMobileDrawer(onLogout) {
        const menuBtn = document.getElementById('svcMobileMenuBtn');
        const closeBtn = document.getElementById('svcMobileCloseBtn');
        const drawer = document.getElementById('svcMobileDrawer');
        const backdrop = document.getElementById('svcMobileBackdrop');
        if (!menuBtn || !drawer || !backdrop) return;

        function openDrawer() {
            drawer.classList.add('open');
            backdrop.classList.add('open');
            menuBtn.setAttribute('aria-expanded', 'true');
            drawer.setAttribute('aria-hidden', 'false');
            backdrop.setAttribute('aria-hidden', 'false');
            document.body.style.overflow = 'hidden';
        }

        function closeDrawer() {
            drawer.classList.remove('open');
            backdrop.classList.remove('open');
            menuBtn.setAttribute('aria-expanded', 'false');
            drawer.setAttribute('aria-hidden', 'true');
            backdrop.setAttribute('aria-hidden', 'true');
            document.body.style.overflow = '';
        }

        menuBtn.addEventListener('click', function () {
            if (drawer.classList.contains('open')) {
                closeDrawer();
            } else {
                openDrawer();
            }
        });

        if (closeBtn) closeBtn.addEventListener('click', closeDrawer);
        backdrop.addEventListener('click', closeDrawer);

        drawer.querySelectorAll('.svc-mobile-acc-trigger').forEach(function (trigger) {
            trigger.addEventListener('click', function () {
                const parent = trigger.closest('.svc-mobile-acc');
                if (parent) parent.classList.toggle('open');
            });
        });

        drawer.addEventListener('click', function (e) {
            if (e.target.closest('a[href]:not([href="javascript:void(0)"]), [data-open-auth]')) {
                closeDrawer();
            }
        });

        const mobileLogoutBtn = document.getElementById('svcMobileLogoutBtn');
        if (mobileLogoutBtn && typeof onLogout === 'function') {
            mobileLogoutBtn.addEventListener('click', onLogout);
        }

        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape' && drawer.classList.contains('open')) {
                closeDrawer();
            }
        });

        const mq = window.matchMedia('(min-width: 1025px)');
        const handleResize = function (ev) {
            if (ev.matches && drawer.classList.contains('open')) {
                closeDrawer();
            }
        };
        if (mq.addEventListener) {
            mq.addEventListener('change', handleResize);
        } else if (mq.addListener) {
            mq.addListener(handleResize);
        }
    }

    document.addEventListener('DOMContentLoaded', () => {
        document.querySelectorAll('[data-open-auth]').forEach(btn => {
            btn.addEventListener('click', (e) => {
                e.preventDefault();
                openAuthModal(btn.getAttribute('data-open-auth') || 'login');
            });
        });

        document.querySelectorAll('[data-switch-pane]').forEach(btn => {
            btn.addEventListener('click', (e) => {
                e.preventDefault();
                switchPane(btn.getAttribute('data-switch-pane'));
            });
        });

        const closeBtn = document.getElementById('svcAuthCloseBtn');
        if (closeBtn) closeBtn.addEventListener('click', closeAuthModal);

        const modal = getModal();
        if (modal) {
            modal.addEventListener('click', (e) => {
                if (e.target === modal) closeAuthModal();
            });
        }

        setupDemoButtons();
        setupForms();
        setupUserDropdown();

        const params = new URLSearchParams(window.location.search);
        if (params.get('openLogin') === '1') {
            const cleanUrl = new URL(window.location.href);
            cleanUrl.searchParams.delete('openLogin');
            window.history.replaceState({}, '', cleanUrl.toString());
            if (!document.getElementById('svcUserMenu')) {
                openAuthModal('login');
            }
        }
    });
})();

function closeAllHeaderDropdowns() {
    document.querySelectorAll('.svc-nav-item.dropdown-open').forEach(function (item) {
        item.classList.remove('dropdown-open');
    });
    if (document.activeElement && document.activeElement !== document.body && typeof document.activeElement.blur === 'function') {
        document.activeElement.blur();
    }
    document.body.classList.add('svc-suppress-card-hover');
}

document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.svc-nav-item').forEach(function (item) {
        let closeTimer = null;
        item.addEventListener('mouseenter', function () {
            if (closeTimer) {
                clearTimeout(closeTimer);
                closeTimer = null;
            }
            if (document.body.classList.contains('svc-suppress-card-hover')) return;
            closeAllHeaderDropdownsNoSuppress();
            item.classList.add('dropdown-open');
        });
        item.addEventListener('mouseleave', function () {
            closeTimer = setTimeout(function () {
                item.classList.remove('dropdown-open');
            }, 160);
        });
    });
});

function closeAllHeaderDropdownsNoSuppress() {
    document.querySelectorAll('.svc-nav-item.dropdown-open').forEach(function (item) {
        item.classList.remove('dropdown-open');
    });
}

document.addEventListener('click', function (e) {
    const link = e.target.closest('.svc-dropdown-link, .svc-nav-trigger');
    if (!link) return;
    if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey || e.button !== 0) {
        closeAllHeaderDropdowns();
        return;
    }
    const href = link.getAttribute('href');
    if (!href || href.startsWith('javascript:')) return;

    e.preventDefault();
    closeAllHeaderDropdowns();
    requestAnimationFrame(function () {
        window.location.href = link.href;
    });
});

window.addEventListener('pagehide', closeAllHeaderDropdowns);

window.addEventListener('pageshow', function () {
    closeAllHeaderDropdowns();
    const enableHover = function () {
        document.body.classList.remove('svc-suppress-card-hover');
    };
    setTimeout(function () {
        window.addEventListener('mousemove', enableHover, { once: true });
        window.addEventListener('touchstart', enableHover, { once: true });
    }, 80);
    setTimeout(enableHover, 250);
});
