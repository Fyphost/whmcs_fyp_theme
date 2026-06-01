/* =====================================================
   BlueHostPro - Domain Search JavaScript
   Domain checker integration
   ===================================================== */
(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', function () {
        initDomainSearch();
        initDomainSuggestions();
    });

    function initDomainSearch() {
        var forms = document.querySelectorAll('form[data-domain-search]');
        forms.forEach(function (form) {
            form.addEventListener('submit', function (e) {
                var input = form.querySelector('input[name="query"], input[name="domain"]');
                if (!input) return;
                var value = input.value.trim();
                if (!value) {
                    e.preventDefault();
                    input.focus();
                    showInlineError(form, 'Please enter a domain name');
                    return;
                }

                // Strip protocol/www if pasted in
                value = value.replace(/^https?:\/\//, '').replace(/^www\./, '').split('/')[0];
                input.value = value;

                if (!/^[a-zA-Z0-9](?:[a-zA-Z0-9\-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9\-]{0,61}[a-zA-Z0-9])?)*$/.test(value)) {
                    e.preventDefault();
                    showInlineError(form, 'Please enter a valid domain name (e.g. example.com)');
                    return;
                }

                var btn = form.querySelector('button[type=submit]');
                if (btn) {
                    btn.dataset.original = btn.innerHTML;
                    btn.innerHTML = '<span class="bhp-spinner me-2"></span> Searching...';
                    btn.disabled = true;
                }
            });
        });
    }

    function showInlineError(form, message) {
        var existing = form.querySelector('.domain-error');
        if (existing) existing.remove();
        var div = document.createElement('div');
        div.className = 'domain-error text-danger small mt-2';
        div.textContent = message;
        form.appendChild(div);
        setTimeout(function () { if (div.parentNode) div.remove(); }, 4000);
    }

    /* ---------- TLD Suggestions Click ---------- */
    function initDomainSuggestions() {
        document.querySelectorAll('[data-tld-suggest]').forEach(function (chip) {
            chip.addEventListener('click', function (e) {
                e.preventDefault();
                var tld = chip.dataset.tldSuggest;
                var input = document.querySelector('input[name="query"], input[name="domain"]');
                if (input && tld) {
                    var current = input.value.replace(/\..+$/, '');
                    if (!current) current = 'yourdomain';
                    input.value = current + tld;
                    input.focus();
                }
            });
        });
    }
})();
