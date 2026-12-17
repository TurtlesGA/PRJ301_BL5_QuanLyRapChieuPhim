(function () {
    'use strict';

    const ctx = () => (typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '');

    function t(key, fallback) {
        if (window.SVCI18n && typeof window.SVCI18n.t === 'function') {
            return window.SVCI18n.t(key, fallback);
        }
        return fallback;
    }

    function parseMinAge(rawRating) {
        if (!rawRating) return 0;
        const upper = rawRating.trim().toUpperCase();
        if (upper.includes('18')) return 18;
        if (upper.includes('16')) return 16;
        if (upper.includes('13')) return 13;
        return 0;
    }

    function isLoggedIn() {
        return Boolean(document.getElementById('svcUserMenu'));
    }

    function requireLoginModal(targetHref) {
        if (targetHref) {
            window.__svcPendingRedirectUrl = targetHref;
        }
        const loginTrigger = document.querySelector('[data-open-auth="login"]');
        if (loginTrigger) {
            loginTrigger.click();
        } else {
            window.location.href = ctx() + '/StarlightViewCinemaPRJ301?openLogin=1';
        }
    }

    function setupAgeWarningLinks() {
        document.addEventListener('click', (e) => {
            const link = e.target.closest('a[href]');
            if (!link) return;

            const rawHref = link.getAttribute('href') || '';
            const isBookingLink = rawHref.includes('/booking/');
            if (isBookingLink && !isLoggedIn()) {
                e.preventDefault();
                requireLoginModal(link.href);
                return;
            }

            if (!link.hasAttribute('data-age-rating')) return;

            const rating = link.getAttribute('data-age-rating') || '';
            const minAge = parseMinAge(rating);
            if (minAge <= 0) return;

            e.preventDefault();
            const targetHref = link.getAttribute('href');
            const title = t('ageWarning.title', 'X\u00e1c nh\u1eadn \u0111\u1ed9 tu\u1ed5i xem phim (' + rating + ')')
                .replace('{rating}', rating);
            const text = t(
                'ageWarning.desc',
                'Phim n\u00e0y c\u00f3 gi\u1edbi h\u1ea1n \u0111\u1ed9 tu\u1ed5i t\u1eeb {age} tu\u1ed5i tr\u1edf l\u00ean. Vui l\u00f2ng x\u00e1c nh\u1eadn b\u1ea1n \u0111\u1ee7 \u0111\u1ed9 tu\u1ed5i theo quy \u0111\u1ecbnh khi mua v\u00e9 v\u00e0 v\u00e0o r\u1ea1p.'
            ).replace('{age}', String(minAge));
            const confirmText = t('ageWarning.confirmBtn', 'T\u00f4i x\u00e1c nh\u1eadn \u0111\u1ee7 ' + minAge + ' tu\u1ed5i')
                .replace('{age}', String(minAge));
            const cancelText = t('ageWarning.cancelBtn', 'Quay l\u1ea1i');

            if (typeof window.Swal !== 'undefined') {
                window.Swal.fire({
                    icon: 'warning',
                    title: title,
                    text: text,
                    showCancelButton: true,
                    confirmButtonText: confirmText,
                    cancelButtonText: cancelText,
                    confirmButtonColor: '#f5b731',
                    cancelButtonColor: '#374151',
                    background: '#141824',
                    color: '#f3f4f6',
                    reverseButtons: true
                }).then((res) => {
                    if (res.isConfirmed && targetHref) {
                        window.location.href = targetHref;
                    }
                });
            } else if (window.confirm(text)) {
                window.location.href = targetHref;
            }
        });
    }

    function setupWatchlistButtons() {
        document.addEventListener('click', async (e) => {
            const btn = e.target.closest('.svc-watchlist-btn');
            if (!btn) return;
            e.preventDefault();
            e.stopPropagation();

            const movieId = btn.getAttribute('data-movie-id');
            if (!movieId) return;

            try {
                const body = new URLSearchParams({ movieId: movieId });
                const res = await fetch(ctx() + '/api/watchlist/toggle', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                    credentials: 'same-origin',
                    body: body.toString()
                });
                if (res.status === 401) {
                    const loginTrigger = document.querySelector('[data-open-auth="login"]');
                    if (loginTrigger) loginTrigger.click();
                    return;
                }
                const data = await res.json();
                if (data && data.success) {
                    const saved = Boolean(data.saved);
                    document.querySelectorAll('.svc-watchlist-btn[data-movie-id="' + movieId + '"]').forEach((el) => {
                        el.classList.toggle('is-saved', saved);
                        el.setAttribute('aria-pressed', String(saved));
                        const heart = el.querySelector('.svc-heart-icon');
                        if (heart) {
                            heart.textContent = saved ? '\u2665' : '\u2661';
                        }
                    });
                    btn.blur();
                    if (btn.getAttribute('data-remove-card') === 'true' && !saved) {
                        const card = btn.closest('.svc-movie-card');
                        if (card) card.remove();
                    }
                }
            } catch (err) {
                // Ignore transient error
            }
        });
    }

    function setupClickableMovieCards() {
        document.addEventListener('click', (e) => {
            if (e.button !== 0) return;
            const sel = window.getSelection ? window.getSelection().toString().trim() : '';
            if (sel) return;

            const card = e.target.closest('.svc-movie-card');
            if (!card) return;
            if (e.target.closest('a, button, input, select, textarea, label')) return;

            const targetLink = card.querySelector('a.svc-card-box-btn--primary[href]')
                || card.querySelector('a.svc-card-box-btn[href]')
                || card.querySelector('a[href]');
            if (!targetLink) return;

            if (!isLoggedIn()) {
                e.preventDefault();
                requireLoginModal(targetLink.href);
                return;
            }

            if (e.ctrlKey || e.metaKey) {
                window.open(targetLink.href, '_blank', 'noopener');
            } else {
                targetLink.click();
            }
        });
    }

    document.addEventListener('DOMContentLoaded', () => {
        setupAgeWarningLinks();
        setupWatchlistButtons();
        setupClickableMovieCards();
    });
})();
