{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.clientareanavservices|default:'My Services'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.clientareanavservices}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center flex-wrap gap-2">
                    <h5 class="card-title mb-0"><i class="bi bi-hdd-stack text-primary me-1"></i> {$LANG.clientareaservices|default:'Services'}</h5>
                    <a href="{$WEB_ROOT}/cart.php" class="btn btn-sm btn-primary"><i class="bi bi-plus me-1"></i>{$LANG.placenewordr|default:'Order New'}</a>
                </div>
                <div class="card-body p-0">
                    {if $services && count($services) > 0}
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>{$LANG.orderproduct}</th>
                                        <th>{$LANG.clientareahostingdomain}</th>
                                        <th>{$LANG.firstpaymentamount|default:'Amount'}</th>
                                        <th>{$LANG.orderbillingcycle}</th>
                                        <th>{$LANG.clientareahostingnextduedate}</th>
                                        <th>{$LANG.clientareastatus}</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                {foreach from=$services item=service}
                                    <tr>
                                        <td>
                                            <div class="fw-700">{$service.product}{if $service.groupname} <span class="text-muted small">({$service.groupname})</span>{/if}</div>
                                        </td>
                                        <td>{if $service.domain}<a href="{$WEB_ROOT}/clientarea.php?action=productdetails&id={$service.id}" class="text-decoration-none">{$service.domain}</a>{else}-{/if}</td>
                                        <td>{$service.firstpaymentamount|default:$service.amount}</td>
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
                            <h5>{$LANG.clientareanoservices|default:'No services yet'}</h5>
                            <p>{$LANG.clientareaorderfirst|default:'Order your first hosting plan in minutes.'}</p>
                            <a href="{$WEB_ROOT}/cart.php" class="btn btn-primary">{$LANG.placenewordr|default:'Place an Order'}</a>
                        </div>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
