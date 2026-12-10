(function () {
    'use strict';

    function lockFormControls(form) {
        if (!form) return;
        form.dataset.svcSubmitting = 'true';
        const buttons = form.querySelectorAll('button[type="submit"], input[type="submit"], button:not([type])');
        buttons.forEach(function (btn) {
            btn.classList.add('svc-btn-submitting');
            setTimeout(function () {
                btn.disabled = true;
            }, 0);
        });
    }

    function unlockAllForms() {
        document.querySelectorAll('form[data-svc-submitting="true"]').forEach(function (form) {
            delete form.dataset.svcSubmitting;
            form.querySelectorAll('.svc-btn-submitting').forEach(function (btn) {
                btn.classList.remove('svc-btn-submitting');
                btn.disabled = false;
            });
        });
    }

    document.addEventListener('submit', function (e) {
        if (e.defaultPrevented) return;
        const form = e.target;
        if (!(form instanceof HTMLFormElement)) return;

        const method = (form.getAttribute('method') || 'GET').toUpperCase();
        const shouldGuard = method !== 'GET' || form.getAttribute('data-guard-submit') === 'true';
        if (!shouldGuard) return;

        if (form.dataset.svcSubmitting === 'true') {
            e.preventDefault();
            return;
        }
        lockFormControls(form);
    });

    const nativeSubmit = HTMLFormElement.prototype.submit;
    HTMLFormElement.prototype.submit = function () {
        const method = (this.getAttribute('method') || 'GET').toUpperCase();
        const shouldGuard = method !== 'GET' || this.getAttribute('data-guard-submit') === 'true';
        if (shouldGuard) {
            if (this.dataset.svcSubmitting === 'true') {
                return;
            }
            lockFormControls(this);
        }
        return nativeSubmit.apply(this, arguments);
    };

    window.addEventListener('pageshow', unlockAllForms);
})();
