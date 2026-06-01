{include file="$template/header.tpl"}

{* ============= HERO SECTION ============= *}
<section class="hero">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <span class="hero-eyebrow"><span class="dot"></span> 99.99% Uptime SLA · 250,000+ Customers</span>
                <h1>Premium hosting<br>built for <span class="highlight">growing businesses</span></h1>
                <p class="lead">Lightning-fast SSD servers, free SSL, daily backups, and 24/7 expert support across 14 global data centers.</p>
                <div class="d-flex flex-wrap gap-2">
                    <a href="{$WEB_ROOT}/cart.php?gid=1" class="btn btn-primary btn-lg">
                        View Plans <i class="bi bi-arrow-right ms-1"></i>
                    </a>
                    <a href="#domain-search" class="btn btn-outline-primary btn-lg">
                        <i class="bi bi-search me-1"></i> Find a Domain
                    </a>
                </div>
                <div class="hero-stats">
                    <div class="hero-stat">
                        <div class="num"><span data-counter="250" data-suffix="K+">250K+</span></div>
                        <div class="label">Active Customers</div>
                    </div>
                    <div class="hero-stat">
                        <div class="num"><span data-counter="99" data-suffix=".99%">99.99%</span></div>
                        <div class="label">Uptime SLA</div>
                    </div>
                    <div class="hero-stat">
                        <div class="num"><span data-counter="14" data-suffix="">14</span></div>
                        <div class="label">Data Centers</div>
                    </div>
                </div>
            </div>
            <div class="col-lg-6 mt-4 mt-lg-0">
                <div class="position-relative">
                    <div class="card shadow-md-bhp border-0 p-4" style="border-radius:16px;">
                        <h6 class="text-muted text-uppercase small mb-3" style="letter-spacing:0.05em;">Server Performance</h6>
                        <div class="d-flex align-items-center justify-content-between mb-3">
                            <div>
                                <div class="fw-700">CPU Load</div>
                                <small class="text-muted">8 vCores</small>
                            </div>
                            <div class="fw-800 text-primary-bhp">12%</div>
                        </div>
                        <div class="progress mb-3" style="height:6px;border-radius:99px;"><div class="progress-bar" style="width:12%;background:#2563EB;"></div></div>
                        <div class="d-flex align-items-center justify-content-between mb-3">
                            <div>
                                <div class="fw-700">Memory</div>
                                <small class="text-muted">32 GB DDR4</small>
                            </div>
                            <div class="fw-800 text-primary-bhp">38%</div>
                        </div>
                        <div class="progress mb-3" style="height:6px;border-radius:99px;"><div class="progress-bar" style="width:38%;background:#2563EB;"></div></div>
                        <div class="d-flex align-items-center justify-content-between mb-3">
                            <div>
                                <div class="fw-700">SSD Storage</div>
                                <small class="text-muted">1 TB NVMe</small>
                            </div>
                            <div class="fw-800 text-primary-bhp">22%</div>
                        </div>
                        <div class="progress mb-3" style="height:6px;border-radius:99px;"><div class="progress-bar" style="width:22%;background:#2563EB;"></div></div>
                        <div class="d-flex align-items-center justify-content-between">
                            <div>
                                <div class="fw-700">Network</div>
                                <small class="text-muted">10 Gbps</small>
                            </div>
                            <div class="fw-800 text-success">Online</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{* ============= DOMAIN SEARCH ============= *}
<section class="section section-sm" id="domain-search">
    <div class="container">
        <div class="text-center mb-4">
            <h2 class="section-title mb-2">Find your perfect domain</h2>
            <p class="text-muted">Search across hundreds of TLDs and register in seconds.</p>
        </div>
        <div class="domain-search-box mx-auto">
            <form action="{$WEB_ROOT}/domainchecker.php" method="post" data-domain-search>
                <div class="domain-search-form">
                    <input type="text" class="form-control" name="query" placeholder="example.com" autocomplete="off" required>
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-search me-1"></i> Search
                    </button>
                </div>
            </form>
            <div class="tld-list">
                <div class="tld">.com <strong>$9.99</strong></div>
                <div class="tld">.net <strong>$11.99</strong></div>
                <div class="tld">.org <strong>$10.99</strong></div>
                <div class="tld">.io <strong>$39.99</strong></div>
                <div class="tld">.co <strong>$24.99</strong></div>
                <div class="tld">.app <strong>$14.99</strong></div>
                <div class="tld">.dev <strong>$12.99</strong></div>
                <div class="tld">.cloud <strong>$19.99</strong></div>
            </div>
        </div>
    </div>
</section>

{* ============= SHARED HOSTING ============= *}
<section class="section section-alt">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Shared Hosting</span>
            <h2 class="section-title">Reliable shared hosting for every project</h2>
            <p class="section-subtitle">Free SSL, daily backups, one-click installs and a 30-day money-back guarantee.</p>
        </div>

        <div class="text-center">
            <div class="billing-toggle" role="group" aria-label="Billing cycle">
                <button type="button" class="active" data-cycle="monthly">Monthly</button>
                <button type="button" data-cycle="quarterly">Quarterly</button>
                <button type="button" data-cycle="semiannually">Semi-Annual</button>
                <button type="button" data-cycle="annually">Annually <span class="save-badge">-20%</span></button>
            </div>
        </div>

        <div class="pricing-grid">
            <div class="pricing-card">
                <div class="plan-name">Starter</div>
                <div class="plan-tagline">Perfect for personal sites</div>
                <div class="price-row">
                    <span class="price-currency">$</span>
                    <span class="price-amount" data-price-monthly="2.99" data-price-quarterly="2.79" data-price-semiannually="2.59" data-price-annually="1.99">2.99</span>
                </div>
                <div class="text-muted text-sm"><span data-cycle-period>/mo</span></div>
                <ul class="pricing-features">
                    <li>10 GB NVMe SSD</li>
                    <li>1 Website</li>
                    <li>Free SSL Certificate</li>
                    <li>Unmetered Bandwidth</li>
                    <li>Daily Backups</li>
                    <li>24/7 Support</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?a=add&pid=1" class="btn btn-outline-primary">Choose Starter</a>
            </div>

            <div class="pricing-card featured">
                <span class="badge-featured">Most Popular</span>
                <div class="plan-name">Business</div>
                <div class="plan-tagline">Great for growing sites</div>
                <div class="price-row">
                    <span class="price-currency">$</span>
                    <span class="price-amount" data-price-monthly="5.99" data-price-quarterly="5.49" data-price-semiannually="4.99" data-price-annually="3.99">5.99</span>
                </div>
                <div class="text-muted text-sm"><span data-cycle-period>/mo</span></div>
                <ul class="pricing-features">
                    <li>50 GB NVMe SSD</li>
                    <li>10 Websites</li>
                    <li>Free SSL + CDN</li>
                    <li>Unmetered Bandwidth</li>
                    <li>Daily Backups</li>
                    <li>Free Domain (1 year)</li>
                    <li>Priority Support</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?a=add&pid=2" class="btn btn-primary">Choose Business</a>
            </div>

            <div class="pricing-card">
                <div class="plan-name">Pro</div>
                <div class="plan-tagline">For high-traffic websites</div>
                <div class="price-row">
                    <span class="price-currency">$</span>
                    <span class="price-amount" data-price-monthly="11.99" data-price-quarterly="10.99" data-price-semiannually="9.99" data-price-annually="7.99">11.99</span>
                </div>
                <div class="text-muted text-sm"><span data-cycle-period>/mo</span></div>
                <ul class="pricing-features">
                    <li>200 GB NVMe SSD</li>
                    <li>Unlimited Websites</li>
                    <li>Free SSL + CDN + WAF</li>
                    <li>Unmetered Bandwidth</li>
                    <li>Hourly Backups</li>
                    <li>Free Domain (1 year)</li>
                    <li>Priority + Phone Support</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?a=add&pid=3" class="btn btn-outline-primary">Choose Pro</a>
            </div>
        </div>
    </div>
</section>

{* ============= VPS HOSTING ============= *}
<section class="section">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">VPS Hosting</span>
            <h2 class="section-title">Powerful KVM virtual private servers</h2>
            <p class="section-subtitle">Full root access, NVMe storage, and instant deployment.</p>
        </div>

        <div class="pricing-grid">
            <div class="pricing-card">
                <div class="plan-name">VPS-1</div>
                <div class="plan-tagline">2 vCPU · 4 GB RAM</div>
                <div class="price-row">
                    <span class="price-currency">$</span>
                    <span class="price-amount">9.99</span>
                </div>
                <div class="text-muted text-sm">/mo</div>
                <ul class="pricing-features">
                    <li>2 vCPU Cores</li>
                    <li>4 GB RAM</li>
                    <li>80 GB NVMe SSD</li>
                    <li>4 TB Bandwidth</li>
                    <li>1 Gbps Network</li>
                    <li>Full Root Access</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?a=add&pid=10" class="btn btn-outline-primary">Order Now</a>
            </div>

            <div class="pricing-card featured">
                <span class="badge-featured">Best Value</span>
                <div class="plan-name">VPS-2</div>
                <div class="plan-tagline">4 vCPU · 8 GB RAM</div>
                <div class="price-row">
                    <span class="price-currency">$</span>
                    <span class="price-amount">19.99</span>
                </div>
                <div class="text-muted text-sm">/mo</div>
                <ul class="pricing-features">
                    <li>4 vCPU Cores</li>
                    <li>8 GB RAM</li>
                    <li>160 GB NVMe SSD</li>
                    <li>8 TB Bandwidth</li>
                    <li>1 Gbps Network</li>
                    <li>Full Root Access</li>
                    <li>Free Snapshot Backups</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?a=add&pid=11" class="btn btn-primary">Order Now</a>
            </div>

            <div class="pricing-card">
                <div class="plan-name">VPS-3</div>
                <div class="plan-tagline">8 vCPU · 16 GB RAM</div>
                <div class="price-row">
                    <span class="price-currency">$</span>
                    <span class="price-amount">39.99</span>
                </div>
                <div class="text-muted text-sm">/mo</div>
                <ul class="pricing-features">
                    <li>8 vCPU Cores</li>
                    <li>16 GB RAM</li>
                    <li>320 GB NVMe SSD</li>
                    <li>16 TB Bandwidth</li>
                    <li>1 Gbps Network</li>
                    <li>Full Root Access</li>
                    <li>Managed Add-on</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?a=add&pid=12" class="btn btn-outline-primary">Order Now</a>
            </div>

            <div class="pricing-card">
                <div class="plan-name">VPS-4</div>
                <div class="plan-tagline">16 vCPU · 32 GB RAM</div>
                <div class="price-row">
                    <span class="price-currency">$</span>
                    <span class="price-amount">79.99</span>
                </div>
                <div class="text-muted text-sm">/mo</div>
                <ul class="pricing-features">
                    <li>16 vCPU Cores</li>
                    <li>32 GB RAM</li>
                    <li>640 GB NVMe SSD</li>
                    <li>32 TB Bandwidth</li>
                    <li>10 Gbps Network</li>
                    <li>Full Root Access</li>
                    <li>Priority Support</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?a=add&pid=13" class="btn btn-outline-primary">Order Now</a>
            </div>
        </div>
    </div>
</section>

{* ============= DEDICATED SERVERS ============= *}
<section class="section section-alt">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Dedicated Servers</span>
            <h2 class="section-title">Bare-metal performance for demanding workloads</h2>
            <p class="section-subtitle">Enterprise-grade hardware with full control and dedicated resources.</p>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-body">
                        <div class="d-flex align-items-center justify-content-between mb-3">
                            <h5 class="mb-0">DS-Bronze</h5>
                            <span class="badge badge-info">Entry</span>
                        </div>
                        <ul class="list-unstyled small mb-3">
                            <li><i class="bi bi-cpu text-primary"></i> Intel Xeon E-2236 (6c/12t)</li>
                            <li><i class="bi bi-memory text-primary"></i> 32 GB DDR4 ECC RAM</li>
                            <li><i class="bi bi-hdd text-primary"></i> 2× 960 GB NVMe SSD</li>
                            <li><i class="bi bi-ethernet text-primary"></i> 1 Gbps Unmetered</li>
                            <li><i class="bi bi-shield text-primary"></i> Free DDoS Protection</li>
                        </ul>
                        <div class="d-flex justify-content-between align-items-baseline mb-3">
                            <div>
                                <span class="h3 fw-800 text-primary-bhp">$129</span>
                                <span class="text-muted small">/mo</span>
                            </div>
                        </div>
                        <a href="{$WEB_ROOT}/cart.php?a=add&pid=20" class="btn btn-outline-primary w-100">Configure</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100" style="border-color: var(--bhp-primary);">
                    <div class="card-body">
                        <div class="d-flex align-items-center justify-content-between mb-3">
                            <h5 class="mb-0">DS-Silver</h5>
                            <span class="badge bg-primary text-white">Most Popular</span>
                        </div>
                        <ul class="list-unstyled small mb-3">
                            <li><i class="bi bi-cpu text-primary"></i> AMD EPYC 7402P (24c/48t)</li>
                            <li><i class="bi bi-memory text-primary"></i> 64 GB DDR4 ECC RAM</li>
                            <li><i class="bi bi-hdd text-primary"></i> 2× 1.92 TB NVMe SSD</li>
                            <li><i class="bi bi-ethernet text-primary"></i> 10 Gbps Unmetered</li>
                            <li><i class="bi bi-shield text-primary"></i> Advanced DDoS Shield</li>
                        </ul>
                        <div class="d-flex justify-content-between align-items-baseline mb-3">
                            <div>
                                <span class="h3 fw-800 text-primary-bhp">$249</span>
                                <span class="text-muted small">/mo</span>
                            </div>
                        </div>
                        <a href="{$WEB_ROOT}/cart.php?a=add&pid=21" class="btn btn-primary w-100">Configure</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-body">
                        <div class="d-flex align-items-center justify-content-between mb-3">
                            <h5 class="mb-0">DS-Gold</h5>
                            <span class="badge badge-info">Enterprise</span>
                        </div>
                        <ul class="list-unstyled small mb-3">
                            <li><i class="bi bi-cpu text-primary"></i> Dual Xeon Gold 6248R (48c)</li>
                            <li><i class="bi bi-memory text-primary"></i> 128 GB DDR4 ECC RAM</li>
                            <li><i class="bi bi-hdd text-primary"></i> 4× 3.84 TB NVMe SSD</li>
                            <li><i class="bi bi-ethernet text-primary"></i> 10 Gbps Unmetered</li>
                            <li><i class="bi bi-shield text-primary"></i> Enterprise DDoS Protection</li>
                        </ul>
                        <div class="d-flex justify-content-between align-items-baseline mb-3">
                            <div>
                                <span class="h3 fw-800 text-primary-bhp">$549</span>
                                <span class="text-muted small">/mo</span>
                            </div>
                        </div>
                        <a href="{$WEB_ROOT}/cart.php?a=add&pid=22" class="btn btn-outline-primary w-100">Configure</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{* ============= CLOUD HOSTING ============= *}
<section class="section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <span class="section-eyebrow">Cloud Hosting</span>
                <h2 class="section-title">Scale on demand with our cloud platform</h2>
                <p class="text-muted mb-4">Auto-scaling cloud infrastructure with hourly billing, instant provisioning, and pay-as-you-grow pricing. Deploy across multiple regions with one click.</p>
                <ul class="list-unstyled">
                    <li class="mb-2"><i class="bi bi-check2-circle text-success me-2"></i> Auto-scaling compute & storage</li>
                    <li class="mb-2"><i class="bi bi-check2-circle text-success me-2"></i> Hourly or monthly billing</li>
                    <li class="mb-2"><i class="bi bi-check2-circle text-success me-2"></i> Multi-region deployments</li>
                    <li class="mb-2"><i class="bi bi-check2-circle text-success me-2"></i> Snapshots & block storage</li>
                    <li class="mb-2"><i class="bi bi-check2-circle text-success me-2"></i> Load balancers & private networks</li>
                </ul>
                <a href="{$WEB_ROOT}/cart.php?gid=6" class="btn btn-primary">
                    Explore Cloud Plans <i class="bi bi-arrow-right ms-1"></i>
                </a>
            </div>
            <div class="col-lg-6 mt-4 mt-lg-0">
                <div class="row g-3">
                    <div class="col-6">
                        <div class="feature-card">
                            <div class="feature-icon"><i class="bi bi-arrows-angle-expand"></i></div>
                            <h6 class="fw-700">Instant Scaling</h6>
                            <p class="small text-muted mb-0">Add resources in seconds, no downtime.</p>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="feature-card">
                            <div class="feature-icon"><i class="bi bi-currency-dollar"></i></div>
                            <h6 class="fw-700">Pay as You Go</h6>
                            <p class="small text-muted mb-0">Only pay for what you actually use.</p>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="feature-card">
                            <div class="feature-icon"><i class="bi bi-globe"></i></div>
                            <h6 class="fw-700">Global Network</h6>
                            <p class="small text-muted mb-0">14 regions, 100+ edge locations.</p>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="feature-card">
                            <div class="feature-icon"><i class="bi bi-shield-check"></i></div>
                            <h6 class="fw-700">Always Secure</h6>
                            <p class="small text-muted mb-0">Enterprise firewalls & encryption.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{* ============= COMPARISON TABLE ============= *}
<section class="section section-alt">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Compare Plans</span>
            <h2 class="section-title">Pick the perfect plan for your needs</h2>
            <p class="section-subtitle">Compare features across our entire hosting product line.</p>
        </div>

        <div class="table-responsive">
            <table class="comparison-table table mb-0">
                <thead>
                    <tr>
                        <th style="width:32%;">Feature</th>
                        <th class="text-center">Shared</th>
                        <th class="text-center">VPS</th>
                        <th class="text-center">Dedicated</th>
                        <th class="text-center">Cloud</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td>Starting Price</td><td class="text-center">$2.99/mo</td><td class="text-center">$9.99/mo</td><td class="text-center">$129/mo</td><td class="text-center">$0.012/hr</td></tr>
                    <tr><td>NVMe SSD Storage</td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td></tr>
                    <tr><td>Free SSL Certificate</td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td></tr>
                    <tr><td>Root Access</td><td class="text-center"><span class="no">—</span></td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td></tr>
                    <tr><td>Auto-scaling</td><td class="text-center"><span class="no">—</span></td><td class="text-center"><span class="no">—</span></td><td class="text-center"><span class="no">—</span></td><td class="text-center"><span class="yes">Yes</span></td></tr>
                    <tr><td>DDoS Protection</td><td class="text-center"><span class="yes">Basic</span></td><td class="text-center"><span class="yes">Standard</span></td><td class="text-center"><span class="yes">Advanced</span></td><td class="text-center"><span class="yes">Enterprise</span></td></tr>
                    <tr><td>24/7 Support</td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Yes</span></td><td class="text-center"><span class="yes">Priority</span></td><td class="text-center"><span class="yes">Priority</span></td></tr>
                    <tr><td>Money-back Guarantee</td><td class="text-center">30 days</td><td class="text-center">14 days</td><td class="text-center">7 days</td><td class="text-center">Pro-rata</td></tr>
                </tbody>
            </table>
        </div>
    </div>
</section>

{* ============= WHY CHOOSE US ============= *}
<section class="section">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Why Choose Us</span>
            <h2 class="section-title">Built for performance & reliability</h2>
            <p class="section-subtitle">The features that have helped 250,000+ businesses succeed online.</p>
        </div>
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <div class="why-item">
                    <div class="why-icon"><i class="bi bi-lightning-charge-fill"></i></div>
                    <div>
                        <h5>Blazing-fast NVMe SSDs</h5>
                        <p>Up to 20× faster than traditional SATA drives, delivering sub-second page loads.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="why-item">
                    <div class="why-icon"><i class="bi bi-shield-lock-fill"></i></div>
                    <div>
                        <h5>Enterprise security</h5>
                        <p>Free SSL, daily malware scanning, WAF and proactive intrusion detection.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="why-item">
                    <div class="why-icon"><i class="bi bi-arrow-clockwise"></i></div>
                    <div>
                        <h5>Automated backups</h5>
                        <p>Daily off-site backups with one-click restore to any point in the last 30 days.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="why-item">
                    <div class="why-icon"><i class="bi bi-headset"></i></div>
                    <div>
                        <h5>24/7 expert support</h5>
                        <p>Real engineers on call around the clock via chat, ticket and phone.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="why-item">
                    <div class="why-icon"><i class="bi bi-graph-up-arrow"></i></div>
                    <div>
                        <h5>99.99% uptime SLA</h5>
                        <p>N+1 redundancy across power, network and storage for industry-leading uptime.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="why-item">
                    <div class="why-icon"><i class="bi bi-globe2"></i></div>
                    <div>
                        <h5>14 global data centers</h5>
                        <p>Deploy close to your users for the lowest possible latency, anywhere on Earth.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{* ============= STATISTICS ============= *}
<section class="section section-alt">
    <div class="container">
        <div class="row g-4">
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-num"><span data-counter="250000" data-suffix="+">250,000+</span></div>
                    <div class="stat-label">Customers Worldwide</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-num"><span data-counter="14" data-suffix="">14</span></div>
                    <div class="stat-label">Global Data Centers</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-num"><span data-counter="99" data-suffix=".99%">99.99%</span></div>
                    <div class="stat-label">Network Uptime</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-num"><span data-counter="15" data-suffix=" yrs">15 yrs</span></div>
                    <div class="stat-label">Industry Experience</div>
                </div>
            </div>
        </div>
    </div>
</section>

{* ============= TESTIMONIALS ============= *}
<section class="section">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Testimonials</span>
            <h2 class="section-title">Loved by developers and businesses</h2>
            <p class="section-subtitle">Real feedback from customers who run their businesses on our platform.</p>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="testimonial-card">
                    <div class="testimonial-stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                    <p class="testimonial-quote">"Migrating our SaaS application was painless. Performance improved noticeably and the support team helped us optimize at every step."</p>
                    <div class="testimonial-author">
                        <div class="testimonial-avatar">SM</div>
                        <div>
                            <div class="name">Sarah Mitchell</div>
                            <div class="role">CTO, TechCorp</div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="testimonial-card">
                    <div class="testimonial-stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                    <p class="testimonial-quote">"Rock-solid uptime and the fastest support response time I've seen from any provider. Our online store has never been more stable."</p>
                    <div class="testimonial-author">
                        <div class="testimonial-avatar">DR</div>
                        <div>
                            <div class="name">David Reyes</div>
                            <div class="role">Founder, ShopOasis</div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="testimonial-card">
                    <div class="testimonial-stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                    <p class="testimonial-quote">"Excellent value for money. The dedicated server we ordered was provisioned in under 30 minutes and ran flawlessly from day one."</p>
                    <div class="testimonial-author">
                        <div class="testimonial-avatar">EJ</div>
                        <div>
                            <div class="name">Emily Johnson</div>
                            <div class="role">DevOps Lead, FinTrack</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{* ============= DATA CENTERS ============= *}
<section class="section section-alt">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Global Network</span>
            <h2 class="section-title">14 strategic data center locations</h2>
            <p class="section-subtitle">Deploy in the region closest to your users for the lowest latency.</p>
        </div>

        <div class="datacenter-grid">
            <div class="datacenter-item"><div class="datacenter-flag">US</div><div><div class="datacenter-name">North America</div><div class="datacenter-city">New York, US</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">US</div><div><div class="datacenter-name">North America</div><div class="datacenter-city">Dallas, US</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">US</div><div><div class="datacenter-name">North America</div><div class="datacenter-city">San Francisco, US</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">CA</div><div><div class="datacenter-name">North America</div><div class="datacenter-city">Toronto, CA</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">UK</div><div><div class="datacenter-name">Europe</div><div class="datacenter-city">London, UK</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">DE</div><div><div class="datacenter-name">Europe</div><div class="datacenter-city">Frankfurt, DE</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">FR</div><div><div class="datacenter-name">Europe</div><div class="datacenter-city">Paris, FR</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">NL</div><div><div class="datacenter-name">Europe</div><div class="datacenter-city">Amsterdam, NL</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">SG</div><div><div class="datacenter-name">Asia Pacific</div><div class="datacenter-city">Singapore</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">JP</div><div><div class="datacenter-name">Asia Pacific</div><div class="datacenter-city">Tokyo, JP</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">IN</div><div><div class="datacenter-name">Asia Pacific</div><div class="datacenter-city">Mumbai, IN</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">AU</div><div><div class="datacenter-name">Asia Pacific</div><div class="datacenter-city">Sydney, AU</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">BR</div><div><div class="datacenter-name">South America</div><div class="datacenter-city">Sao Paulo, BR</div></div></div>
            <div class="datacenter-item"><div class="datacenter-flag">ZA</div><div><div class="datacenter-name">Africa</div><div class="datacenter-city">Johannesburg, ZA</div></div></div>
        </div>
    </div>
</section>

{* ============= FAQ ============= *}
<section class="section">
    <div class="container">
        <div class="row">
            <div class="col-lg-4">
                <span class="section-eyebrow">FAQ</span>
                <h2 class="section-title">Frequently asked questions</h2>
                <p class="text-muted">Can't find what you're looking for? Visit our <a href="{$WEB_ROOT}/knowledgebase.php">knowledgebase</a> or <a href="{$WEB_ROOT}/contact.php">contact our team</a>.</p>
            </div>
            <div class="col-lg-8">
                <div class="faq accordion" id="faqAccordion">
                    <div class="accordion-item">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">Do you offer a money-back guarantee?</button>
                        </h2>
                        <div id="faq1" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">Yes. All shared hosting plans include a 30-day money-back guarantee. VPS and dedicated server plans include a 14-day and 7-day guarantee respectively.</div>
                        </div>
                    </div>
                    <div class="accordion-item">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">Can I migrate my existing website for free?</button>
                        </h2>
                        <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">Yes. Our migration team will move your website, emails and databases at no additional cost. Most migrations are completed within 24 hours.</div>
                        </div>
                    </div>
                    <div class="accordion-item">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">What payment methods do you accept?</button>
                        </h2>
                        <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">We accept all major credit cards (Visa, MasterCard, American Express), PayPal, Stripe, bank transfers and select cryptocurrencies.</div>
                        </div>
                    </div>
                    <div class="accordion-item">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4">Is technical support included?</button>
                        </h2>
                        <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">All plans include 24/7 support via ticket and live chat. Higher-tier plans also include priority phone support and dedicated account managers.</div>
                        </div>
                    </div>
                    <div class="accordion-item">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq5">Can I upgrade my plan later?</button>
                        </h2>
                        <div id="faq5" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">Absolutely. You can upgrade any service from your client area at any time. Upgrades are pro-rated and applied instantly with no downtime.</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
