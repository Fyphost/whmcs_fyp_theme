{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.clientareanavinvoices|default:'My Invoices'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.clientareanavinvoices}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            <div class="row g-3 mb-4">
                <div class="col-md-3 col-6">
                    <div class="dashboard-widget">
                        <div class="widget-title">{$LANG.invoicestotal|default:'Total Invoiced'}</div>
                        <div class="widget-value">{$totalinvoiced|default:'$0.00'}</div>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="dashboard-widget">
                        <div class="widget-title">{$LANG.invoicestotalpaid|default:'Total Paid'}</div>
                        <div class="widget-value text-success">{$totalpaid|default:'$0.00'}</div>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="dashboard-widget">
                        <div class="widget-title">{$LANG.invoicesoutstanding|default:'Outstanding'}</div>
                        <div class="widget-value text-warning">{$outstanding|default:'$0.00'}</div>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="dashboard-widget">
                        <div class="widget-title">{$LANG.invoicesoverdue|default:'Overdue'}</div>
                        <div class="widget-value text-danger">{$overdue|default:'$0.00'}</div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="card-title mb-0"><i class="bi bi-receipt text-primary me-1"></i> {$LANG.clientareanavinvoices}</h5>
                </div>
                <div class="card-body p-0">
                    {if $invoices && count($invoices) > 0}
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>{$LANG.invoicenumber|default:'Invoice #'}</th>
                                        <th>{$LANG.invoicesdatecreated|default:'Date Created'}</th>
                                        <th>{$LANG.invoicesdatedue|default:'Due Date'}</th>
                                        <th>{$LANG.invoicestotal|default:'Total'}</th>
                                        <th>{$LANG.invoicesstatus|default:'Status'}</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                {foreach from=$invoices item=invoice}
                                    <tr>
                                        <td><strong>#{$invoice.invoicenum|default:$invoice.id}</strong></td>
                                        <td class="small">{$invoice.datecreated|default:$invoice.date}</td>
                                        <td class="small">{$invoice.datedue|default:$invoice.duedate}</td>
                                        <td class="fw-700">{$invoice.total}</td>
                                        <td><span class="badge badge-{$invoice.status|lower}">{$invoice.statustext|default:$invoice.status}</span></td>
                                        <td>
                                            <a href="{$WEB_ROOT}/viewinvoice.php?id={$invoice.id}" class="btn btn-sm btn-outline-primary">{$LANG.invoicesview|default:'View'}</a>
                                            {if $invoice.status eq 'Unpaid' || $invoice.status eq 'Overdue'}
                                                <a href="{$WEB_ROOT}/viewinvoice.php?id={$invoice.id}" class="btn btn-sm btn-primary">{$LANG.invoicespay|default:'Pay'}</a>
                                            {/if}
                                        </td>
                                    </tr>
                                {/foreach}
                                </tbody>
                            </table>
                        </div>
                    {else}
                        <div class="empty-state m-3">
                            <div class="empty-icon"><i class="bi bi-receipt"></i></div>
                            <h5>{$LANG.clientareanoinvoices|default:'No invoices yet'}</h5>
                            <p>{$LANG.clientareainvoicesempty|default:'Your invoices will appear here once generated.'}</p>
                        </div>
                    {/if}
                </div>
            </div>

            {if $pagination}
                <div class="d-flex justify-content-center mt-4">{$pagination}</div>
            {/if}
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
