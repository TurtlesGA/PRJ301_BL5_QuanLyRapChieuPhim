(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', () => {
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

        const dropdownConfigs = [
            {
                dropdown: document.getElementById('svcGenreDropdown'),
                trigger: document.getElementById('svcGenreTrigger'),
                input: document.getElementById('svcGenreInput'),
                optionSelector: '.svc-genre-option:not(.svc-age-option)',
                attr: 'data-genre'
            },
            {
                dropdown: document.getElementById('svcAgeRatingDropdown'),
                trigger: document.getElementById('svcAgeRatingTrigger'),
                input: document.getElementById('svcAgeRatingInput'),
                optionSelector: '.svc-age-option',
                attr: 'data-age-rating'
            }
        ].filter(c => c.dropdown && c.trigger && c.input);

        if (!form || dropdownConfigs.length === 0) return;

        function setOpen(cfg, open) {
            cfg.dropdown.classList.toggle('open', open);
            cfg.trigger.setAttribute('aria-expanded', open ? 'true' : 'false');
        }

        function closeAll(exceptDropdown) {
            dropdownConfigs.forEach(cfg => {
                if (cfg.dropdown !== exceptDropdown) {
                    setOpen(cfg, false);
                }
            });
        }

        dropdownConfigs.forEach(cfg => {
            cfg.trigger.addEventListener('click', (e) => {
                e.stopPropagation();
                const willOpen = !cfg.dropdown.classList.contains('open');
                closeAll(cfg.dropdown);
                setOpen(cfg, willOpen);
            });

            cfg.dropdown.querySelectorAll(cfg.optionSelector).forEach(btn => {
                btn.addEventListener('click', () => {
                    cfg.input.value = btn.getAttribute(cfg.attr) || '';
                    setOpen(cfg, false);
                    if (typeof form.requestSubmit === 'function') {
                        form.requestSubmit();
                    } else {
                        form.submit();
                    }
                });
            });
        });

        document.addEventListener('click', (e) => {
            dropdownConfigs.forEach(cfg => {
                if (!cfg.dropdown.contains(e.target)) {
                    setOpen(cfg, false);
                }
            });
        });

        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape') {
                closeAll(null);
            }
        });
    });
})();
