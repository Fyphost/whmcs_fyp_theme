{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.clientareahomeheader|default:'Welcome back'}{if $clientsdetails.firstname}, {$clientsdetails.firstname}{/if}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome|default:'Dashboard'}</a></li>
                <li class="breadcrumb-item active">{$pagetitle|default:'Overview'}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            {if $announcements && count($announcements) > 0}
                {foreach from=$announcements item=announcement}
                    <div class="alert alert-info alert-dismissible">
                        <strong><i class="bi bi-megaphone me-1"></i> {$announcement.title}</strong>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                {/foreach}
            {/if}

            {* ===== Stats Widgets ===== *}
            <div class="row g-3 mb-4">
                <div class="col-md-6 col-xl-3">
                    <div class="dashboard-widget">
                        <div class="widget-icon"><i class="bi bi-hdd-stack"></i></div>
                        <div class="widget-title">{$LANG.clientareanavservices}</div>
                        <div class="widget-value">{$clientsstats.numactiveproducts|default:'0'}</div>
                        <div class="widget-meta"><i class="bi bi-arrow-right"></i> <a href="{$WEB_ROOT}/clientarea.php?action=services" class="text-decoration-none">View all</a></div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="dashboard-widget">
                        <div class="widget-icon"><i class="bi bi-globe"></i></div>
                        <div class="widget-title">{$LANG.clientareanavdomains}</div>
                        <div class="widget-value">{$clientsstats.numactivedomains|default:'0'}</div>
                        <div class="widget-meta"><i class="bi bi-arrow-right"></i> <a href="{$WEB_ROOT}/clientarea.php?action=domains" class="text-decoration-none">Manage</a></div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="dashboard-widget">
                        <div class="widget-icon"><i class="bi bi-receipt"></i></div>
                        <div class="widget-title">{$LANG.clientareaunpaidinvoices|default:'Unpaid Invoices'}</div>
                        <div class="widget-value">{$clientsstats.numunpaidinvoices|default:'0'}</div>
                        <div class="widget-meta"><i class="bi bi-arrow-right"></i> <a href="{$WEB_ROOT}/clientarea.php?action=invoices" class="text-decoration-none">View invoices</a></div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="dashboard-widget">
                        <div class="widget-icon"><i class="bi bi-life-preserver"></i></div>
                        <div class="widget-title">{$LANG.activetickets|default:'Open Tickets'}</div>
                        <div class="widget-value">{$clientsstats.numactivetickets|default:'0'}</div>
                        <div class="widget-meta"><i class="bi bi-arrow-right"></i> <a href="{$WEB_ROOT}/supporttickets.php" class="text-decoration-none">View tickets</a></div>
                    </div>
                </div>
            </div>

            {* ===== Account Status Card ===== *}
            <div class="row g-3 mb-4">
                <div class="col-lg-8">
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="card-title mb-0">{$LANG.clientareayouractiveproducts|default:'Active Services'}</h5>
                            <a href="{$WEB_ROOT}/clientarea.php?action=services" class="btn btn-link p-0">{$LANG.clientareaviewall|default:'View All'} <i class="bi bi-arrow-right"></i></a>
                        </div>
                        <div class="card-body p-0">
                            {if $clientsservices && count($clientsservices) > 0}
                                <div class="table-responsive">
                                    <table class="table table-hover mb-0">
                                        <thead>
                                            <tr>
                                                <th>{$LANG.orderproduct}</th>
                                                <th>{$LANG.clientareahostingdomain}</th>
                                                <th>{$LANG.orderbillingcycle}</th>
                                                <th>{$LANG.clientareahostingnextduedate}</th>
                                                <th>{$LANG.clientareastatus}</th>
                                                <th></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                        {foreach from=$clientsservices item=service}
                                            <tr>
                                                <td><strong>{$service.product}</strong></td>
                                                <td>{$service.domain|default:'-'}</td>
                                                <td>{$service.billingcycle}</td>
                                                <td>{$service.nextduedate}</td>
                                                <td><span class="badge status-{$service.status|lower}">{$service.statustext|default:$service.status}</span></td>
                                                <td><a href="{$WEB_ROOT}/clientarea.php?action=productdetails&id={$service.id}" class="btn btn-sm btn-outline-primary">{$LANG.viewdetails|default:'View'}</a></td>
                                            </tr>
                                        {/foreach}
                                        </tbody>
                                    </table>
                                </div>
                            {else}
                                <div class="empty-state m-3">
                                    <div class="empty-icon"><i class="bi bi-hdd-stack"></i></div>
                                    <h5>{$LANG.clientareanoservices|default:'No active services yet'}</h5>
                                    <p>{$LANG.clientareaorderfirst|default:'Order your first hosting plan and get online in minutes.'}</p>
                                    <a href="{$WEB_ROOT}/cart.php" class="btn btn-primary">{$LANG.placenewordr|default:'Place an Order'}</a>
                                </div>
                            {/if}
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card mb-3">
                        <div class="card-header">
                            <h6 class="card-title mb-0"><i class="bi bi-cash-stack me-1 text-primary"></i> {$LANG.creditbalance}</h6>
                        </div>
                        <div class="card-body text-center">
                            <div class="h2 fw-800 text-primary-bhp mb-1">{$clientcreditformatted|default:'$0.00'}</div>
                            <p class="text-muted small mb-3">{$LANG.creditbalancedesc|default:'Available account credit'}</p>
                            <a href="{$WEB_ROOT}/clientarea.php?action=addfunds" class="btn btn-primary btn-sm w-100">{$LANG.addfunds}</a>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">
                            <h6 class="card-title mb-0"><i class="bi bi-bell me-1 text-primary"></i> {$LANG.recentnews|default:'Recent Activity'}</h6>
                        </div>
                        <div class="card-body p-0">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item small">
                                    <i class="bi bi-receipt text-primary me-1"></i> {$LANG.lastloginat|default:'Last login'}: {$clientsdetails.lastlogin|default:'Just now'}
                                </li>
                                <li class="list-group-item small">
                                    <i class="bi bi-shield-check text-success me-1"></i> {$LANG.accountsecurity|default:'Account secured'}
                                </li>
                                <li class="list-group-item small">
                                    <i class="bi bi-envelope-check text-primary me-1"></i> {$LANG.emailverified|default:'Email verified'}
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            {* ===== Quick Actions ===== *}
            <div class="card">
                <div class="card-header">
                    <h5 class="card-title mb-0">{$LANG.quickactions|default:'Quick Actions'}</h5>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-6 col-md-3">
                            <a href="{$WEB_ROOT}/cart.php" class="text-decoration-none">
                                <div class="feature-card text-center">
                                    <div class="feature-icon mx-auto"><i class="bi bi-cart-plus"></i></div>
                                    <h6 class="mb-1">{$LANG.placenewordr|default:'New Order'}</h6>
                                </div>
                            </a>
                        </div>
                        <div class="col-6 col-md-3">
                            <a href="{$WEB_ROOT}/submitticket.php" class="text-decoration-none">
                                <div class="feature-card text-center">
                                    <div class="feature-icon mx-auto"><i class="bi bi-life-preserver"></i></div>
                                    <h6 class="mb-1">{$LANG.opennewticket}</h6>
                                </div>
                            </a>
                        </div>
                        <div class="col-6 col-md-3">
                            <a href="{$WEB_ROOT}/domainchecker.php" class="text-decoration-none">
                                <div class="feature-card text-center">
                                    <div class="feature-icon mx-auto"><i class="bi bi-search"></i></div>
                                    <h6 class="mb-1">{$LANG.navregisterdomain|default:'Find Domain'}</h6>
                                </div>
                            </a>
                        </div>
                        <div class="col-6 col-md-3">
                            <a href="{$WEB_ROOT}/knowledgebase.php" class="text-decoration-none">
                                <div class="feature-card text-center">
                                    <div class="feature-icon mx-auto"><i class="bi bi-book"></i></div>
                                    <h6 class="mb-1">{$LANG.knowledgebase}</h6>
                                </div>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
