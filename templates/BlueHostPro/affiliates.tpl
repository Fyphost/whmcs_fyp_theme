{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.affiliatestitle|default:'Affiliate Program'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.affiliatestitle}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    {if !$affiliate}
        {* Activation page *}
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card">
                    <div class="card-body p-5 text-center">
                        <div class="feature-icon mx-auto mb-3"><i class="bi bi-people"></i></div>
                        <h3 class="fw-800">{$LANG.affiliateactivate|default:'Become an Affiliate'}</h3>
                        <p class="text-muted">{$LANG.affiliateactivatedesc|default:'Earn commission by referring new customers to us. Activate your affiliate account in one click.'}</p>

                        <div class="row g-3 mt-3">
                            <div class="col-md-4"><div class="bg-soft p-3 rounded-3"><div class="h4 fw-800 text-primary-bhp">{$pay_amount|default:'$50'}</div><small class="text-muted">{$LANG.affiliatesignupbonus|default:'Sign-up Bonus'}</small></div></div>
                            <div class="col-md-4"><div class="bg-soft p-3 rounded-3"><div class="h4 fw-800 text-primary-bhp">{$commission_pct|default:'25%'}</div><small class="text-muted">{$LANG.affiliatecommission|default:'Commission Rate'}</small></div></div>
                            <div class="col-md-4"><div class="bg-soft p-3 rounded-3"><div class="h4 fw-800 text-primary-bhp">90 {$LANG.days|default:'days'}</div><small class="text-muted">{$LANG.affiliatecookielife|default:'Cookie Lifetime'}</small></div></div>
                        </div>

                        <form method="post" action="{$smarty.server.PHP_SELF}" class="mt-4">
                            <input type="hidden" name="token" value="{$token}">
                            <input type="hidden" name="activate" value="true">
                            <button type="submit" class="btn btn-primary btn-lg"><i class="bi bi-rocket-takeoff me-1"></i>{$LANG.affiliateactivatebutton|default:'Activate Affiliate Account'}</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    {else}
        {* Active Affiliate Dashboard *}
        <div class="client-layout">
            {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

            <div class="client-main">
                <div class="row g-3 mb-4">
                    <div class="col-md-6 col-xl-3">
                        <div class="dashboard-widget">
                            <div class="widget-icon"><i class="bi bi-cash"></i></div>
                            <div class="widget-title">{$LANG.affiliatesbalance}</div>
                            <div class="widget-value text-success">{$balance}</div>
                        </div>
                    </div>
                    <div class="col-md-6 col-xl-3">
                        <div class="dashboard-widget">
                            <div class="widget-icon"><i class="bi bi-hourglass-split"></i></div>
                            <div class="widget-title">{$LANG.affiliatespending|default:'Pending'}</div>
                            <div class="widget-value">{$pending|default:'$0.00'}</div>
                        </div>
                    </div>
                    <div class="col-md-6 col-xl-3">
                        <div class="dashboard-widget">
                            <div class="widget-icon"><i class="bi bi-mouse2"></i></div>
                            <div class="widget-title">{$LANG.affiliateshits|default:'Hits'}</div>
                            <div class="widget-value">{$hits|default:0}</div>
                        </div>
                    </div>
                    <div class="col-md-6 col-xl-3">
                        <div class="dashboard-widget">
                            <div class="widget-icon"><i class="bi bi-cart-check"></i></div>
                            <div class="widget-title">{$LANG.affiliatessignups|default:'Conversions'}</div>
                            <div class="widget-value">{$signups|default:0}</div>
                        </div>
                    </div>
                </div>

                {* Referral Link *}
                <div class="card mb-4">
                    <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-link-45deg text-primary me-1"></i>{$LANG.affiliatesreferalllink|default:'Your Referral Link'}</h5></div>
                    <div class="card-body">
                        <p class="text-muted small">{$LANG.affiliatesreferalllinkdesc|default:'Share this link to earn commissions on every successful referral.'}</p>
                        <div class="input-group">
                            <input type="text" id="affLink" class="form-control" value="{$WEB_ROOT}/?affid={$affid}" readonly>
                            <button class="btn btn-primary" data-copy="{$WEB_ROOT}/?affid={$affid}"><i class="bi bi-clipboard me-1"></i>{$LANG.copy|default:'Copy'}</button>
                        </div>

                        <div class="row g-3 mt-3">
                            <div class="col-md-6">
                                <small class="text-uppercase fw-700 text-muted">{$LANG.affiliatebanners|default:'Banners'}</small>
                                <p class="small">Use our banners to promote on your website.</p>
                                <a href="#" class="btn btn-outline-primary btn-sm">View Banners</a>
                            </div>
                            <div class="col-md-6">
                                <small class="text-uppercase fw-700 text-muted">{$LANG.affiliatesocialshare|default:'Share'}</small>
                                <div class="d-flex gap-2 mt-2">
                                    <a href="#" class="btn btn-outline-primary btn-sm"><i class="bi bi-facebook"></i></a>
                                    <a href="#" class="btn btn-outline-primary btn-sm"><i class="bi bi-twitter-x"></i></a>
                                    <a href="#" class="btn btn-outline-primary btn-sm"><i class="bi bi-linkedin"></i></a>
                                    <a href="#" class="btn btn-outline-primary btn-sm"><i class="bi bi-envelope"></i></a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                {* Withdraw / Stats *}
                <div class="row g-3">
                    <div class="col-lg-6">
                        <div class="card h-100">
                            <div class="card-header"><h6 class="card-title mb-0"><i class="bi bi-bank text-primary me-1"></i>{$LANG.affiliateswithdrawreq|default:'Withdraw Request'}</h6></div>
                            <div class="card-body">
                                {if $withdrawalreqthreshold}<p class="text-muted small">{$LANG.affiliatesthreshold|default:'Minimum withdrawal'}: {$withdrawalreqthreshold}</p>{/if}
                                <form method="post" action="{$smarty.server.PHP_SELF}">
                                    <input type="hidden" name="token" value="{$token}">
                                    <input type="hidden" name="action" value="withdrawreq">
                                    <button type="submit" class="btn btn-primary"{if !$withdrawreqavailable} disabled{/if}>{$LANG.affiliatesrequestwithdrawal|default:'Request Withdrawal'}</button>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="card h-100">
                            <div class="card-header"><h6 class="card-title mb-0"><i class="bi bi-graph-up text-primary me-1"></i>{$LANG.affiliateperformance|default:'Performance'}</h6></div>
                            <div class="card-body">
                                <div class="d-flex justify-content-between mb-2"><span class="text-muted small">{$LANG.affiliatecvrrate|default:'Conversion rate'}</span><strong>{if $hits > 0}{($signups / $hits * 100)|string_format:"%.2f"}%{else}0%{/if}</strong></div>
                                <div class="d-flex justify-content-between mb-2"><span class="text-muted small">{$LANG.affiliateearningstotal|default:'Total earnings'}</span><strong>{$balance}</strong></div>
                                <div class="d-flex justify-content-between"><span class="text-muted small">{$LANG.affiliatecommission|default:'Commission rate'}</span><strong>{$payamount|default:'25%'}</strong></div>
                            </div>
                        </div>
                    </div>
                </div>

                {* Referrals *}
                {if $referrals}
                    <div class="card mt-4">
                        <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-person-check text-primary me-1"></i>{$LANG.affiliatesreferrallist|default:'Recent Referrals'}</h5></div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead><tr><th>{$LANG.date}</th><th>{$LANG.orderproduct}</th><th>{$LANG.amount|default:'Amount'}</th><th>{$LANG.commission|default:'Commission'}</th><th>{$LANG.status}</th></tr></thead>
                                    <tbody>
                                        {foreach from=$referrals item=ref}
                                            <tr><td>{$ref.date}</td><td>{$ref.product}</td><td>{$ref.amount}</td><td class="fw-700">{$ref.commission}</td><td><span class="badge badge-{if $ref.status eq 'Pending'}pending{else}active{/if}">{$ref.status}</span></td></tr>
                                        {/foreach}
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                {/if}
            </div>
        </div>
    {/if}
</div>

{include file="$template/footer.tpl"}
