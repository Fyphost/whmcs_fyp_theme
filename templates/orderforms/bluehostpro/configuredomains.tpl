{*
 * BlueHostPro - Configure Domains
 *}

<div class="order-stepper">
    <div class="order-step completed"><div class="step-bubble"><i class="bi bi-check"></i></div><div class="step-label">{$LANG.cartchooseproduct|default:'Choose'}</div></div>
    <div class="order-step active"><div class="step-bubble">2</div><div class="step-label">{$LANG.cartconfiguredomains|default:'Configure Domains'}</div></div>
    <div class="order-step"><div class="step-bubble">3</div><div class="step-label">{$LANG.cartreview|default:'Review'}</div></div>
    <div class="order-step"><div class="step-bubble">4</div><div class="step-label">{$LANG.checkout|default:'Checkout'}</div></div>
</div>

<h2 class="fw-800 mb-1">{$LANG.cartconfiguredomainsheader|default:'Configure Your Domains'}</h2>
<p class="text-muted mb-4">{$LANG.cartconfiguredomainsdesc|default:'Configure registration period, nameservers, and add-ons for each domain.'}</p>

{if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

<form method="post" action="{$smarty.server.PHP_SELF}?a=confdomains" class="needs-validation" novalidate>
    <input type="hidden" name="token" value="{$token}">

    <div class="row g-4">
        <div class="col-lg-8">
            {foreach from=$domains item=domain key=num}
                <div class="config-section">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="mb-0">
                            <i class="bi bi-globe text-primary me-1"></i> {$domain.domain}
                            <span class="badge badge-info ms-2">{$domain.type}</span>
                        </h5>
                        <a href="{$smarty.server.PHP_SELF}?a=remove&domain={$num}" class="text-danger small" data-cart-remove><i class="bi bi-x-circle me-1"></i>{$LANG.cartremove|default:'Remove'}</a>
                    </div>

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label">{$LANG.domainregperiod|default:'Registration Period'}</label>
                            <select name="domains[{$num}][regperiod]" class="form-select">
                                {foreach from=$domain.periods item=period}
                                    <option value="{$period.years}" {if $period.years eq $domain.regperiod}selected{/if}>{$period.years} {$LANG.orderyears|default:'year(s)'} - {$period.price}</option>
                                {/foreach}
                            </select>
                        </div>

                        {if $domain.type eq 'transfer'}
                        <div class="col-md-6">
                            <label class="form-label">{$LANG.domainepp|default:'EPP / Auth Code'}</label>
                            <input type="text" name="domains[{$num}][eppcode]" class="form-control" value="{$domain.eppcode|escape}">
                        </div>
                        {/if}
                    </div>

                    {if $domain.dnsmanagementprice || $domain.emailforwardingprice || $domain.idprotectionprice}
                    <div class="mt-3">
                        <h6 class="small fw-700 text-uppercase text-muted mb-2" style="letter-spacing:.05em;">{$LANG.cartaddons|default:'Domain Add-ons'}</h6>
                        {if $domain.dnsmanagementprice}
                            <div class="config-option {if $domain.dnsmanagement}selected{/if}">
                                <label>
                                    <span><input type="checkbox" name="domains[{$num}][dnsmanagement]" value="1" {if $domain.dnsmanagement}checked{/if}> <span class="opt-name">{$LANG.domaindnsmanagement|default:'DNS Management'}</span></span>
                                    <span class="opt-price">{$domain.dnsmanagementprice}</span>
                                </label>
                            </div>
                        {/if}
                        {if $domain.emailforwardingprice}
                            <div class="config-option {if $domain.emailforwarding}selected{/if}">
                                <label>
                                    <span><input type="checkbox" name="domains[{$num}][emailforwarding]" value="1" {if $domain.emailforwarding}checked{/if}> <span class="opt-name">{$LANG.domainemailforwarding|default:'Email Forwarding'}</span></span>
                                    <span class="opt-price">{$domain.emailforwardingprice}</span>
                                </label>
                            </div>
                        {/if}
                        {if $domain.idprotectionprice}
                            <div class="config-option {if $domain.idprotection}selected{/if}">
                                <label>
                                    <span><input type="checkbox" name="domains[{$num}][idprotection]" value="1" {if $domain.idprotection}checked{/if}> <span class="opt-name">{$LANG.domainidprotection|default:'ID Protection'}</span><br><small class="text-muted">Hide your personal info from public WHOIS</small></span>
                                    <span class="opt-price">{$domain.idprotectionprice}</span>
                                </label>
                            </div>
                        {/if}
                    </div>
                    {/if}

                    <div class="mt-3">
                        <h6 class="small fw-700 text-uppercase text-muted mb-2" style="letter-spacing:.05em;">{$LANG.domainnameservers|default:'Nameservers'}</h6>
                        <div class="row g-2">
                            <div class="col-md-6"><input type="text" class="form-control form-control-sm" name="domains[{$num}][ns1]" placeholder="ns1.bluehostpro.com" value="{$domain.ns1|default:'ns1.bluehostpro.com'|escape}"></div>
                            <div class="col-md-6"><input type="text" class="form-control form-control-sm" name="domains[{$num}][ns2]" placeholder="ns2.bluehostpro.com" value="{$domain.ns2|default:'ns2.bluehostpro.com'|escape}"></div>
                        </div>
                    </div>
                </div>
            {/foreach}

            <button type="submit" class="btn btn-primary btn-lg w-100">{$LANG.cartcontinue|default:'Continue'} <i class="bi bi-arrow-right ms-1"></i></button>
        </div>

        <div class="col-lg-4">
            {include file="orderforms/bluehostpro/_sidebar_summary.tpl"}
        </div>
    </div>
</form>
