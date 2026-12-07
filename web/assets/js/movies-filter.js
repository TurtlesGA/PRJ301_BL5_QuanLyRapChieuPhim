(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', () => {
        const dropdown = document.getElementById('svcGenreDropdown');
        const trigger = document.getElementById('svcGenreTrigger');
        const genreInput = document.getElementById('svcGenreInput');
        const form = document.getElementById('svcMoviesFilterForm');

        if (form) {
            form.addEventListener('submit', () => {
                const qInput = form.querySelector('input[name="q"]');
                if (qInput) {
                    const cleaned = qInput.value.trim().replace(/\s+/g, ' ');
                    qInput.value = cleaned;
                    if (!cleaned) {
                        qInput.disabled = true;
                    }
                }
                const langInput = form.querySelector('input[name="lang"]');
                if (langInput && window.SVCI18n) {
                    langInput.value = window.SVCI18n.getLang();
                }
            });
        }

        if (!dropdown || !trigger || !genreInput || !form) return;

        function setOpen(open) {
            dropdown.classList.toggle('open', open);
            trigger.setAttribute('aria-expanded', open ? 'true' : 'false');
        }

        trigger.addEventListener('click', (e) => {
            e.stopPropagation();
            setOpen(!dropdown.classList.contains('open'));
        });

        dropdown.querySelectorAll('.svc-genre-option').forEach(btn => {
            btn.addEventListener('click', () => {
                genreInput.value = btn.getAttribute('data-genre') || '';
                setOpen(false);
                if (typeof form.requestSubmit === 'function') {
                    form.requestSubmit();
                } else {
                    form.submit();
                }
            });
        });

        document.addEventListener('click', (e) => {
            if (!dropdown.contains(e.target)) {
                setOpen(false);
            }
        });

        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape') {
                setOpen(false);
            }
        });
    });
})();
