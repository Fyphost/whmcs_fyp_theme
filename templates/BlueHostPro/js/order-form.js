/* =====================================================
   BlueHostPro - Order Form JavaScript
   Multi-step checkout, cart, configurable options
   ===================================================== */
(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', function () {
        initProductCards();
        initCycleOptions();
        initDomainTabs();
        initConfigOptions();
        initPaymentMethods();
        initPromoCode();
        initCartActions();
        initFormValidation();
    });

    /* ---------- Product Selection ---------- */
    function initProductCards() {
        document.querySelectorAll('.product-card').forEach(function (card) {
            card.addEventListener('click', function (e) {
                if (e.target.closest('a, button, input, select')) return;
                var link = card.dataset.orderUrl;
                if (link) window.location.href = link;
            });
        });
    }

    /* ---------- Cycle Picker (Order Form) ---------- */
    function initCycleOptions() {
        var groups = document.querySelectorAll('.cycle-picker');
        groups.forEach(function (group) {
            var options = group.querySelectorAll('.cycle-option');
            options.forEach(function (opt) {
                opt.addEventListener('click', function () {
                    options.forEach(function (o) { o.classList.remove('selected'); });
                    opt.classList.add('selected');
                    var radio = opt.querySelector('input[type=radio]');
                    if (radio) {
                        radio.checked = true;
                        radio.dispatchEvent(new Event('change', { bubbles: true }));
                    }
                });
            });
        });
    }

    /* ---------- Domain Step Tabs ---------- */
    function initDomainTabs() {
        var tabs = document.querySelectorAll('.domain-tab');
        tabs.forEach(function (tab) {
            tab.addEventListener('click', function () {
                tabs.forEach(function (t) { t.classList.remove('active'); });
                tab.classList.add('active');
                var target = tab.dataset.target;
                document.querySelectorAll('.domain-pane').forEach(function (pane) {
                    pane.classList.toggle('d-none', pane.dataset.pane !== target);
                });
                var input = tab.querySelector('input[type=radio]');
                if (input) input.checked = true;
            });
        });
    }

    /* ---------- Configurable Options ---------- */
    function initConfigOptions() {
        document.querySelectorAll('.config-option').forEach(function (opt) {
            opt.addEventListener('click', function (e) {
                if (e.target.tagName === 'INPUT') return;
                var input = opt.querySelector('input[type=radio], input[type=checkbox]');
                if (!input) return;
                if (input.type === 'radio') {
                    var name = input.name;
                    document.querySelectorAll('input[name="' + name + '"]').forEach(function (i) {
                        var parent = i.closest('.config-option');
                        if (parent) parent.classList.remove('selected');
                    });
                    input.checked = true;
                    opt.classList.add('selected');
                } else {
                    input.checked = !input.checked;
                    opt.classList.toggle('selected', input.checked);
                }
                input.dispatchEvent(new Event('change', { bubbles: true }));
            });
        });

        // Initialize state from existing checked inputs
        document.querySelectorAll('.config-option input:checked').forEach(function (input) {
            var parent = input.closest('.config-option');
            if (parent) parent.classList.add('selected');
        });
    }

    /* ---------- Payment Methods ---------- */
    function initPaymentMethods() {
        document.querySelectorAll('.payment-method').forEach(function (pm) {
            pm.addEventListener('click', function () {
                document.querySelectorAll('.payment-method').forEach(function (p) { p.classList.remove('selected'); });
                pm.classList.add('selected');
                var input = pm.querySelector('input[type=radio]');
                if (input) {
                    input.checked = true;
                    input.dispatchEvent(new Event('change', { bubbles: true }));
                }
            });
        });

        document.querySelectorAll('.payment-method input:checked').forEach(function (i) {
            var parent = i.closest('.payment-method');
            if (parent) parent.classList.add('selected');
        });
    }

    /* ---------- Promo Code ---------- */
    function initPromoCode() {
        var btn = document.getElementById('applyPromoCode');
        var input = document.getElementById('promoCodeInput');
        var msg = document.getElementById('promoCodeMessage');
        if (!btn || !input) return;

        btn.addEventListener('click', function (e) {
            e.preventDefault();
            var code = input.value.trim();
            if (!code) {
                showPromoMessage(msg, 'Please enter a promo code', 'warning');
                return;
            }

            // Set hidden form field and submit if a form exists
            var form = btn.closest('form');
            if (form) {
                var hidden = form.querySelector('input[name="promocode"]');
                if (!hidden) {
                    hidden = document.createElement('input');
                    hidden.type = 'hidden';
                    hidden.name = 'promocode';
                    form.appendChild(hidden);
                }
                hidden.value = code;
                var submitFlag = form.querySelector('input[name="validatepromo"]');
                if (!submitFlag) {
                    submitFlag = document.createElement('input');
                    submitFlag.type = 'hidden';
                    submitFlag.name = 'validatepromo';
                    submitFlag.value = '1';
                    form.appendChild(submitFlag);
                }
                form.submit();
            } else {
                showPromoMessage(msg, 'Promo code applied at checkout.', 'success');
            }
        });

        input.addEventListener('keypress', function (e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                btn.click();
            }
        });
    }

    function showPromoMessage(el, text, type) {
        if (!el) return;
        el.textContent = text;
        el.className = 'small mt-2 text-' + (type === 'success' ? 'success' : (type === 'warning' ? 'warning' : 'danger'));
    }

    /* ---------- Cart Actions ---------- */
    function initCartActions() {
        document.querySelectorAll('[data-cart-remove]').forEach(function (link) {
            link.addEventListener('click', function (e) {
                if (!confirm('Remove this item from your cart?')) {
                    e.preventDefault();
                }
            });
        });

        document.querySelectorAll('[data-cart-empty]').forEach(function (link) {
            link.addEventListener('click', function (e) {
                if (!confirm('Empty your shopping cart?')) {
                    e.preventDefault();
                }
            });
        });
    }

    /* ---------- Form Validation ---------- */
    function initFormValidation() {
        document.querySelectorAll('form.needs-validation').forEach(function (form) {
            form.addEventListener('submit', function (e) {
                if (!form.checkValidity()) {
                    e.preventDefault();
                    e.stopPropagation();
                }
                form.classList.add('was-validated');
            });
        });
    }
})();
