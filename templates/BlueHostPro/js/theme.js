/* =====================================================
   BlueHostPro - Theme JavaScript
   Sticky header, mobile nav, smooth scroll, FAQ, billing toggle
   ===================================================== */
(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', function () {
        initStickyHeader();
        initSmoothScroll();
        initBillingToggle();
        initBackToTop();
        initTooltips();
        initDismissibleAlerts();
        initCopyButtons();
        initPasswordToggle();
        initCounterAnimations();
    });

    /* ---------- Sticky Header ---------- */
    function initStickyHeader() {
        var header = document.getElementById('siteHeader');
        if (!header) return;
        var lastScroll = 0;
        window.addEventListener('scroll', function () {
            var scroll = window.scrollY;
            if (scroll > 16) {
                header.classList.add('scrolled');
            } else {
                header.classList.remove('scrolled');
            }
            lastScroll = scroll;
        }, { passive: true });
    }

    /* ---------- Smooth scroll for hash links ---------- */
    function initSmoothScroll() {
        document.querySelectorAll('a[href^="#"]:not([href="#"])').forEach(function (link) {
            link.addEventListener('click', function (e) {
                var id = link.getAttribute('href');
                var target = document.querySelector(id);
                if (target) {
                    e.preventDefault();
                    target.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            });
        });
    }

    /* ---------- Billing Cycle Toggle ---------- */
    function initBillingToggle() {
        var toggles = document.querySelectorAll('.billing-toggle');
        toggles.forEach(function (toggle) {
            var buttons = toggle.querySelectorAll('button');
            buttons.forEach(function (btn) {
                btn.addEventListener('click', function () {
                    buttons.forEach(function (b) { b.classList.remove('active'); });
                    btn.classList.add('active');
                    var cycle = btn.dataset.cycle || 'monthly';
                    updatePricingForCycle(cycle);
                    document.dispatchEvent(new CustomEvent('bhp:cycle-changed', { detail: { cycle: cycle } }));
                });
            });
        });
    }

    function updatePricingForCycle(cycle) {
        document.querySelectorAll('[data-price-monthly]').forEach(function (el) {
            var price;
            switch (cycle) {
                case 'quarterly': price = el.dataset.priceQuarterly; break;
                case 'semiannually': price = el.dataset.priceSemiannually; break;
                case 'annually': price = el.dataset.priceAnnually; break;
                case 'biennially': price = el.dataset.priceBiennially; break;
                case 'triennially': price = el.dataset.priceTriennially; break;
                default: price = el.dataset.priceMonthly;
            }
            if (price) el.textContent = price;
        });

        document.querySelectorAll('[data-cycle-period]').forEach(function (el) {
            el.textContent = '/' + cycleSuffix(cycle);
        });
    }

    function cycleSuffix(cycle) {
        switch (cycle) {
            case 'quarterly': return 'qtr';
            case 'semiannually': return '6 mo';
            case 'annually': return 'yr';
            case 'biennially': return '2 yr';
            case 'triennially': return '3 yr';
            default: return 'mo';
        }
    }

    /* ---------- Back to top ---------- */
    function initBackToTop() {
        var btn = document.getElementById('backToTop');
        if (!btn) {
            btn = document.createElement('button');
            btn.id = 'backToTop';
            btn.className = 'btn btn-primary';
            btn.style.cssText = 'position:fixed;bottom:24px;right:24px;width:44px;height:44px;border-radius:50%;display:none;align-items:center;justify-content:center;padding:0;z-index:1040;box-shadow:0 6px 16px rgba(37,99,235,0.4);';
            btn.innerHTML = '<i class="bi bi-arrow-up"></i>';
            btn.setAttribute('aria-label', 'Back to top');
            document.body.appendChild(btn);
        }
        window.addEventListener('scroll', function () {
            btn.style.display = window.scrollY > 600 ? 'inline-flex' : 'none';
        }, { passive: true });
        btn.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    /* ---------- Bootstrap Tooltips ---------- */
    function initTooltips() {
        if (typeof bootstrap === 'undefined' || !bootstrap.Tooltip) return;
        document.querySelectorAll('[data-bs-toggle="tooltip"]').forEach(function (el) {
            new bootstrap.Tooltip(el);
        });
    }

    /* ---------- Dismissible alerts auto-dismiss ---------- */
    function initDismissibleAlerts() {
        document.querySelectorAll('.alert-auto-dismiss').forEach(function (alert) {
            setTimeout(function () {
                if (typeof bootstrap !== 'undefined' && bootstrap.Alert) {
                    bootstrap.Alert.getOrCreateInstance(alert).close();
                }
            }, 6000);
        });
    }

    /* ---------- Copy to clipboard buttons ---------- */
    function initCopyButtons() {
        document.querySelectorAll('[data-copy]').forEach(function (btn) {
            btn.addEventListener('click', function () {
                var value = btn.dataset.copy;
                if (!value) return;
                if (navigator.clipboard) {
                    navigator.clipboard.writeText(value).then(function () {
                        var orig = btn.innerHTML;
                        btn.innerHTML = '<i class="bi bi-check2"></i> Copied';
                        setTimeout(function () { btn.innerHTML = orig; }, 1500);
                    });
                }
            });
        });
    }

    /* ---------- Password show/hide ---------- */
    function initPasswordToggle() {
        document.querySelectorAll('[data-toggle-password]').forEach(function (btn) {
            btn.addEventListener('click', function () {
                var target = document.querySelector(btn.dataset.togglePassword);
                if (!target) return;
                if (target.type === 'password') {
                    target.type = 'text';
                    btn.innerHTML = '<i class="bi bi-eye-slash"></i>';
                } else {
                    target.type = 'password';
                    btn.innerHTML = '<i class="bi bi-eye"></i>';
                }
            });
        });
    }

    /* ---------- Animated counters ---------- */
    function initCounterAnimations() {
        var counters = document.querySelectorAll('[data-counter]');
        if (!counters.length || !('IntersectionObserver' in window)) return;
        var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    animateCounter(entry.target);
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.5 });
        counters.forEach(function (c) { observer.observe(c); });
    }

    function animateCounter(el) {
        var target = parseFloat(el.dataset.counter);
        var suffix = el.dataset.suffix || '';
        var duration = parseInt(el.dataset.duration || '1500', 10);
        var startTime = null;
        function step(ts) {
            if (!startTime) startTime = ts;
            var progress = Math.min((ts - startTime) / duration, 1);
            var value = Math.floor(progress * target);
            el.textContent = formatNumber(value) + suffix;
            if (progress < 1) requestAnimationFrame(step);
            else el.textContent = formatNumber(target) + suffix;
        }
        requestAnimationFrame(step);
    }

    function formatNumber(n) {
        return n.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ',');
    }

    // Expose for other scripts
    window.BHP = window.BHP || {};
    window.BHP.updatePricingForCycle = updatePricingForCycle;
})();
