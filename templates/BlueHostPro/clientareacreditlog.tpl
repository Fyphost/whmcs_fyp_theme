{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.creditbalance}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.creditbalance}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            <div class="row g-3 mb-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body text-center">
                            <div class="widget-icon mx-auto mb-2"><i class="bi bi-cash-stack"></i></div>
                            <div class="widget-title">{$LANG.creditbalance}</div>
                            <div class="widget-value text-primary-bhp">{$balance|default:$clientcreditformatted|default:'$0.00'}</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body text-center">
                            <div class="widget-icon mx-auto mb-2"><i class="bi bi-plus-circle"></i></div>
                            <div class="widget-title">{$LANG.addfunds}</div>
                            <p class="text-muted small mb-3">{$LANG.addfundsdesc|default:'Top up your account credit at any time.'}</p>
                            <a href="{$WEB_ROOT}/clientarea.php?action=addfunds" class="btn btn-primary btn-sm">{$LANG.addfunds}</a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h5 class="card-title mb-0"><i class="bi bi-journal-text text-primary me-1"></i> {$LANG.creditbalancetitle|default:'Credit Transactions'}</h5>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th>{$LANG.date}</th>
                                    <th>{$LANG.creditdescription|default:'Description'}</th>
                                    <th class="text-end">{$LANG.creditamountin|default:'Amount In'}</th>
                                    <th class="text-end">{$LANG.creditamountout|default:'Amount Out'}</th>
                                </tr>
                            </thead>
                            <tbody>
                            {if $credits && count($credits) > 0}
                                {foreach from=$credits item=credit}
                                    <tr>
                                        <td>{$credit.date}</td>
                                        <td>{$credit.description}</td>
                                        <td class="text-end {if $credit.in > 0}text-success fw-700{/if}">{if $credit.in > 0}{$credit.in}{else}-{/if}</td>
                                        <td class="text-end {if $credit.out > 0}text-danger{/if}">{if $credit.out > 0}{$credit.out}{else}-{/if}</td>
                                    </tr>
                                {/foreach}
                            {else}
                                <tr><td colspan="4" class="text-center text-muted py-4">{$LANG.creditnone|default:'No credit transactions yet'}</td></tr>
                            {/if}
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
