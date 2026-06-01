{include file="$template/header.tpl"}

<section class="hero" style="padding:4rem 0 3rem;">
    <div class="container">
        <div class="text-center">
            <span class="hero-eyebrow"><i class="bi bi-search"></i> Domain Search</span>
            <h1 class="mb-3">Find your perfect domain name</h1>
            <p class="lead mx-auto" style="max-width:560px;">Search across hundreds of TLDs and register your domain in just a few clicks.</p>
        </div>

        <div class="domain-search-box mx-auto mt-4">
            <form action="{$WEB_ROOT}/domainchecker.php" method="post" data-domain-search>
                <input type="hidden" name="token" value="{$token}">
                <input type="hidden" name="checktype" value="domain">

                <div class="mb-3">
                    <div class="domain-option-tabs">
                        <div class="domain-tab active" data-target="register">
                            <i class="bi bi-plus-circle"></i>
                            <div class="tab-title">Register</div>
                            <div class="tab-desc">New domain</div>
                        </div>
                        <div class="domain-tab" data-target="transfer">
                            <i class="bi bi-arrow-left-right"></i>
                            <div class="tab-title">Transfer</div>
                            <div class="tab-desc">Move to us</div>
                        </div>
                        <div class="domain-tab" data-target="own">
                            <i class="bi bi-globe"></i>
                            <div class="tab-title">I own this</div>
                            <div class="tab-desc">Use existing</div>
                        </div>
                    </div>
                </div>

                <div class="domain-search-form">
                    <input type="text" class="form-control" name="domain" placeholder="example.com" autocomplete="off" autofocus required value="{$smarty.post.domain|escape}">
                    <button type="submit" class="btn btn-primary"><i class="bi bi-search me-1"></i> Search</button>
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

{* TLD Pricing Table *}
<section class="section">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">All TLDs</span>
            <h2 class="section-title">Complete TLD pricing</h2>
            <p class="section-subtitle">Transparent pricing across hundreds of extensions.</p>
        </div>

        {if $pricing}
            <div class="card">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th>{$LANG.domaintld|default:'Extension'}</th>
                                    <th class="text-end">{$LANG.domainregister|default:'Register'}</th>
                                    <th class="text-end">{$LANG.domaintransfer|default:'Transfer'}</th>
                                    <th class="text-end">{$LANG.domainrenew|default:'Renew'}</th>
                                </tr>
                            </thead>
                            <tbody>
                                {foreach $pricing as $extension => $prices}
                                    <tr>
                                        <td><strong class="text-primary-bhp">{$extension}</strong></td>
                                        <td class="text-end">{$prices.register}</td>
                                        <td class="text-end">{$prices.transfer}</td>
                                        <td class="text-end">{$prices.renew}</td>
                                    </tr>
                                {/foreach}
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        {else}
            {* Default static pricing list *}
            <div class="card">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th>{$LANG.domaintld|default:'Extension'}</th>
                                    <th class="text-end">{$LANG.domainregister|default:'Register'}</th>
                                    <th class="text-end">{$LANG.domaintransfer|default:'Transfer'}</th>
                                    <th class="text-end">{$LANG.domainrenew|default:'Renew'}</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr><td><strong class="text-primary-bhp">.com</strong></td><td class="text-end">$9.99</td><td class="text-end">$9.99</td><td class="text-end">$11.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.net</strong></td><td class="text-end">$11.99</td><td class="text-end">$11.99</td><td class="text-end">$12.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.org</strong></td><td class="text-end">$10.99</td><td class="text-end">$10.99</td><td class="text-end">$11.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.io</strong></td><td class="text-end">$39.99</td><td class="text-end">$39.99</td><td class="text-end">$44.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.co</strong></td><td class="text-end">$24.99</td><td class="text-end">$24.99</td><td class="text-end">$26.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.app</strong></td><td class="text-end">$14.99</td><td class="text-end">$14.99</td><td class="text-end">$16.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.dev</strong></td><td class="text-end">$12.99</td><td class="text-end">$12.99</td><td class="text-end">$14.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.cloud</strong></td><td class="text-end">$19.99</td><td class="text-end">$19.99</td><td class="text-end">$21.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.tech</strong></td><td class="text-end">$49.99</td><td class="text-end">$49.99</td><td class="text-end">$54.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.online</strong></td><td class="text-end">$34.99</td><td class="text-end">$34.99</td><td class="text-end">$39.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.store</strong></td><td class="text-end">$54.99</td><td class="text-end">$54.99</td><td class="text-end">$59.99</td></tr>
                                <tr><td><strong class="text-primary-bhp">.xyz</strong></td><td class="text-end">$1.99</td><td class="text-end">$11.99</td><td class="text-end">$12.99</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        {/if}
    </div>
</section>

{include file="$template/footer.tpl"}
