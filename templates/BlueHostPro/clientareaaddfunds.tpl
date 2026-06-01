{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.addfunds}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php?action=creditlog">{$LANG.creditbalance}</a></li>
                <li class="breadcrumb-item active">{$LANG.addfunds}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            <div class="row g-4">
                <div class="col-lg-8">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="card-title mb-0"><i class="bi bi-plus-circle text-primary me-1"></i> {$LANG.addfunds}</h5>
                        </div>
                        <div class="card-body">
                            {if $addfundsdisabled}
                                <div class="alert alert-info">{$LANG.addfundsdisabled|default:'Add Funds is currently disabled.'}</div>
                            {else}
                                <p class="text-muted small mb-4">{$LANG.addfundsdescription|default:'Top up your account credit. Funds will be added immediately upon successful payment.'}</p>

                                {if $errormessage}
                                    <div class="alert alert-danger">{$errormessage}</div>
                                {/if}

                                <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                                    <input type="hidden" name="token" value="{$token}">
                                    <input type="hidden" name="a" value="add">

                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label class="form-label">{$LANG.addfundsamount|default:'Amount'}</label>
                                            <div class="input-group">
                                                <span class="input-group-text">{$currency.prefix|default:'$'}</span>
                                                <input type="number" step="0.01" min="{$minimumamount|default:5}" max="{$maximumamount|default:10000}" name="amount" class="form-control" required>
                                            </div>
                                            <div class="form-text">
                                                {if $minimumamount}{$LANG.addfundsmin|default:'Minimum'}: {$currency.prefix}{$minimumamount}{/if}
                                                {if $maximumamount} &middot; {$LANG.addfundsmax|default:'Maximum'}: {$currency.prefix}{$maximumamount}{/if}
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">{$LANG.orderpaymentmethod}</label>
                                            <select name="paymentmethod" class="form-select" required>
                                                {foreach from=$gateways item=gateway}
                                                    <option value="{$gateway.sysname}">{$gateway.name}</option>
                                                {/foreach}
                                            </select>
                                        </div>
                                    </div>

                                    <button type="submit" class="btn btn-primary mt-4">
                                        {$LANG.addfundssubmit|default:'Add Funds'} <i class="bi bi-arrow-right ms-1"></i>
                                    </button>
                                </form>
                            {/if}
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card">
                        <div class="card-header"><h6 class="card-title mb-0">{$LANG.creditbalance}</h6></div>
                        <div class="card-body text-center">
                            <div class="h2 fw-800 text-primary-bhp">{$clientcreditformatted|default:'$0.00'}</div>
                            <p class="text-muted small mb-0">{$LANG.creditbalancedesc|default:'Available account credit'}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
