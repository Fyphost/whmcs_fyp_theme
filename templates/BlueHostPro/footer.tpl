</main>
{* ============= END MAIN CONTENT ============= *}

{* ============= FOOTER ============= *}
<footer class="site-footer">
    {if $bodyclass eq 'homepage' || !$inClientArea}
    <div class="footer-cta">
        <div class="container">
            <div class="footer-cta-inner">
                <div class="row align-items-center">
                    <div class="col-lg-8">
                        <h3 class="text-white mb-2">Ready to launch your project?</h3>
                        <p class="text-white-50 mb-0">Get started in minutes with our high-performance hosting platform. 30-day money-back guarantee.</p>
                    </div>
                    <div class="col-lg-4 text-lg-end mt-3 mt-lg-0">
                        <a href="{$WEB_ROOT}/cart.php" class="btn btn-light btn-lg">
                            Get Started <i class="bi bi-arrow-right ms-1"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    {/if}

    <div class="footer-main">
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-4">
                    <img src="{$WEB_ROOT}/templates/{$template}/assets/images/logo-white.svg" alt="{$companyname}" height="40" class="mb-3">
                    <p class="text-light-emphasis">Premium hosting solutions trusted by 250,000+ customers worldwide. Fast, reliable, and secure infrastructure for your online success.</p>
                    <div class="footer-social mt-3">
                        <a href="#" aria-label="Facebook"><i class="bi bi-facebook"></i></a>
                        <a href="#" aria-label="Twitter"><i class="bi bi-twitter-x"></i></a>
                        <a href="#" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
                        <a href="#" aria-label="YouTube"><i class="bi bi-youtube"></i></a>
                        <a href="#" aria-label="GitHub"><i class="bi bi-github"></i></a>
                    </div>
                </div>

                <div class="col-6 col-md-3 col-lg-2">
                    <h6 class="footer-title">Hosting</h6>
                    <ul class="footer-links">
                        <li><a href="{$WEB_ROOT}/cart.php?gid=1">Shared Hosting</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?gid=2">Reseller Hosting</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?gid=3">WordPress Hosting</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?gid=4">VPS Hosting</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?gid=5">Dedicated Servers</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?gid=6">Cloud Hosting</a></li>
                    </ul>
                </div>

                <div class="col-6 col-md-3 col-lg-2">
                    <h6 class="footer-title">Domains</h6>
                    <ul class="footer-links">
                        <li><a href="{$WEB_ROOT}/domainchecker.php">Register Domain</a></li>
                        <li><a href="{$WEB_ROOT}/domainchecker.php?transfer=1">Transfer Domain</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?a=add&domain=register">Bulk Register</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?gid=addons">SSL Certificates</a></li>
                        <li><a href="{$WEB_ROOT}/cart.php?gid=email">Email Hosting</a></li>
                    </ul>
                </div>

                <div class="col-6 col-md-3 col-lg-2">
                    <h6 class="footer-title">Support</h6>
                    <ul class="footer-links">
                        <li><a href="{$WEB_ROOT}/knowledgebase.php">{$LANG.knowledgebase}</a></li>
                        <li><a href="{$WEB_ROOT}/announcements.php">{$LANG.announcementstitle}</a></li>
                        <li><a href="{$WEB_ROOT}/serverstatus.php">Network Status</a></li>
                        <li><a href="{$WEB_ROOT}/downloads.php">Downloads</a></li>
                        <li><a href="{$WEB_ROOT}/submitticket.php">Submit Ticket</a></li>
                        <li><a href="{$WEB_ROOT}/contact.php">{$LANG.contactus}</a></li>
                    </ul>
                </div>

                <div class="col-6 col-md-3 col-lg-2">
                    <h6 class="footer-title">Company</h6>
                    <ul class="footer-links">
                        <li><a href="#">About Us</a></li>
                        <li><a href="#">Data Centers</a></li>
                        <li><a href="{$WEB_ROOT}/affiliates.php">Affiliate Program</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Acceptable Use</a></li>
                    </ul>
                </div>
            </div>

            <hr class="footer-divider">

            <div class="row align-items-center">
                <div class="col-md-6">
                    <p class="footer-copyright mb-0">
                        &copy; {$date_year|default:$smarty.now|date_format:"%Y"} {$companyname}. All rights reserved.
                    </p>
                </div>
                <div class="col-md-6 text-md-end">
                    <div class="footer-payments">
                        <span class="payment-badge">VISA</span>
                        <span class="payment-badge">MasterCard</span>
                        <span class="payment-badge">AMEX</span>
                        <span class="payment-badge">PayPal</span>
                        <span class="payment-badge">Stripe</span>
                        <span class="payment-badge">Crypto</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</footer>

{* ============= JS ============= *}
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="{$WEB_ROOT}/templates/{$template}/js/theme.js"></script>
<script src="{$WEB_ROOT}/templates/{$template}/js/order-form.js"></script>
<script src="{$WEB_ROOT}/templates/{$template}/js/domain-search.js"></script>

{$footeroutput}

</body>
</html>
