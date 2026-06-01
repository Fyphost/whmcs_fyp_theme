{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <h1 class="page-title">{$LANG.invoicenumber|default:'Invoice'} #{$invoicenum|default:$invoiceid}</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                        <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php?action=invoices">{$LANG.clientareanavinvoices}</a></li>
                        <li class="breadcrumb-item active">#{$invoicenum|default:$invoiceid}</li>
                    </ol>
                </nav>
            </div>
            <div class="d-flex gap-2 flex-wrap">
                <a href="{$WEB_ROOT}/dl.php?type=i&id={$invoiceid}" class="btn btn-outline-primary"><i class="bi bi-download me-1"></i>{$LANG.invoicedownload|default:'Download PDF'}</a>
                <button class="btn btn-outline-primary" onclick="window.print()"><i class="bi bi-printer me-1"></i>{$LANG.invoiceprint|default:'Print'}</button>
            </div>
        </div>
    </div>
</div>

<div class="container py-4">
    <div class="row g-4">
        <div class="col-lg-8">
            <div class="card invoice-print">
                <div class="card-body p-4">
                    {* Invoice Header *}
                    <div class="d-flex justify-content-between align-items-start flex-wrap gap-3 mb-4 pb-4 border-bottom">
                        <div>
                            <img src="{$WEB_ROOT}/templates/{$template}/assets/images/logo.svg" alt="{$companyname}" height="40">
                            <div class="small text-muted mt-2">
                                {$companyname}<br>
                                {if $payto}{$payto}{/if}
                            </div>
                        </div>
                        <div class="text-end">
                            <h4 class="mb-1">{$LANG.invoicenumber|default:'Invoice'} #{$invoicenum|default:$invoiceid}</h4>
                            <span class="badge badge-{$status|lower} mb-2">{$status}</span>
                            <div class="small text-muted">
                                {$LANG.invoicesdatecreated|default:'Date Created'}: {$datecreated}<br>
                                {$LANG.invoicesdatedue|default:'Due Date'}: {$datedue}{if $datepaid}<br>{$LANG.invoicedatepaid|default:'Date Paid'}: {$datepaid}{/if}
                            </div>
                        </div>
                    </div>

                    {* Bill From / To *}
                    <div class="row g-3 mb-4">
                        <div class="col-md-6">
                            <small class="text-uppercase text-muted fw-700" style="letter-spacing:.05em;">{$LANG.invoicedfrom|default:'Invoiced From'}</small>
                            <div class="small mt-1">
                                {if $payto}{$payto|nl2br}{else}{$companyname}{/if}
                            </div>
                        </div>
                        <div class="col-md-6 text-md-end">
                            <small class="text-uppercase text-muted fw-700" style="letter-spacing:.05em;">{$LANG.invoicedto|default:'Invoiced To'}</small>
                            <div class="small mt-1">
                                <strong>{$clientsdetails.firstname} {$clientsdetails.lastname}</strong>{if $clientsdetails.companyname}<br>{$clientsdetails.companyname}{/if}<br>
                                {$clientsdetails.address1}{if $clientsdetails.address2}<br>{$clientsdetails.address2}{/if}<br>
                                {$clientsdetails.city}{if $clientsdetails.state}, {$clientsdetails.state}{/if} {$clientsdetails.postcode}<br>
                                {$clientsdetails.country}<br>
                                {$clientsdetails.email}
                            </div>
                        </div>
                    </div>

                    {* Line Items *}
                    <div class="table-responsive mb-4">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>{$LANG.invoicedescription|default:'Description'}</th>
                                    <th class="text-end">{$LANG.invoicelineitemtotal|default:'Amount'}</th>
                                </tr>
                            </thead>
                            <tbody>
                            {foreach from=$invoiceitems item=item}
                                <tr>
                                    <td>{$item.description|nl2br}</td>
                                    <td class="text-end">{$item.amount}</td>
                                </tr>
                            {/foreach}
                            </tbody>
                        </table>
                    </div>

                    {* Totals *}
                    <div class="row justify-content-end">
                        <div class="col-md-5">
                            <div class="cart-line"><span class="label">{$LANG.invoicessubtotal|default:'Subtotal'}</span><span class="value">{$subtotal}</span></div>
                            {if $taxrate gt 0}<div class="cart-line"><span class="label">{$taxname} ({$taxrate}%)</span><span class="value">{$tax}</span></div>{/if}
                            {if $taxrate2 gt 0}<div class="cart-line"><span class="label">{$taxname2} ({$taxrate2}%)</span><span class="value">{$tax2}</span></div>{/if}
                            {if $credit gt 0}<div class="cart-line"><span class="label">{$LANG.invoicescredit|default:'Credit'}</span><span class="value">-{$credit}</span></div>{/if}
                            <div class="cart-total">
                                <span class="label">{$LANG.invoicestotal|default:'Total'}</span>
                                <span class="value">{$total}</span>
                            </div>
                            {if $balance gt 0}
                                <div class="cart-line mt-2"><span class="label fw-700">{$LANG.invoicebalance|default:'Balance Due'}</span><span class="value text-danger fw-800">{$balance}</span></div>
                            {/if}
                        </div>
                    </div>

                    {* Transactions *}
                    {if $transactions && count($transactions) > 0}
                    <hr class="my-4">
                    <h6 class="fw-700 mb-3">{$LANG.invoicestransactions|default:'Transactions'}</h6>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>{$LANG.transdate|default:'Date'}</th>
                                <th>{$LANG.transgateway|default:'Gateway'}</th>
                                <th>{$LANG.transid|default:'Transaction ID'}</th>
                                <th class="text-end">{$LANG.transamount|default:'Amount'}</th>
                            </tr>
                        </thead>
                        <tbody>
                            {foreach from=$transactions item=trans}
                                <tr>
                                    <td class="small">{$trans.date}</td>
                                    <td class="small">{$trans.gateway}</td>
                                    <td class="small"><code>{$trans.transid}</code></td>
                                    <td class="text-end fw-700">{$trans.amount}</td>
                                </tr>
                            {/foreach}
                        </tbody>
                    </table>
                    {/if}

                    {if $notes}
                    <hr class="my-4">
                    <h6 class="fw-700">{$LANG.invoicenotes|default:'Notes'}</h6>
                    <p class="small text-muted">{$notes|nl2br}</p>
                    {/if}
                </div>
            </div>
        </div>

        {* Sidebar *}
        <div class="col-lg-4">
            {if $status eq 'Unpaid' || $status eq 'Overdue'}
                <div class="card">
                    <div class="card-header"><h6 class="card-title mb-0"><i class="bi bi-credit-card text-primary me-1"></i> {$LANG.invoicespay|default:'Pay Invoice'}</h6></div>
                    <div class="card-body">
                        <div class="alert {if $status eq 'Overdue'}alert-danger{else}alert-warning{/if} mb-3">
                            <strong>{$LANG.invoicebalance|default:'Balance Due'}:</strong> {$balance|default:$total}
                        </div>

                        <form method="post" action="{$WEB_ROOT}/viewinvoice.php?id={$invoiceid}" id="frmPayment">
                            <input type="hidden" name="invoiceid" value="{$invoiceid}">

                            <div class="mb-3">
                                <label class="form-label">{$LANG.orderpaymentmethod|default:'Payment Method'}</label>
                                <select name="paymentmethod" class="form-select">
                                    {foreach from=$gatewayslist item=gateway}
                                        <option value="{$gateway.sysname}" {if $paymentmethod eq $gateway.sysname}selected{/if}>{$gateway.name}</option>
                                    {/foreach}
                                </select>
                            </div>

                            <button type="submit" name="paynow" class="btn btn-primary w-100"><i class="bi bi-shield-check me-1"></i>{$LANG.invoicespaynow|default:'Pay Now'}</button>
                        </form>

                        {if $applycreditbutton}
                            <form method="post" action="{$smarty.server.PHP_SELF}?id={$invoiceid}" class="mt-2">
                                <input type="hidden" name="applycredit" value="true">
                                <input type="hidden" name="token" value="{$token}">
                                <button type="submit" class="btn btn-outline-primary w-100">{$LANG.invoiceapplycredit|default:'Apply Credit'}</button>
                            </form>
                        {/if}
                    </div>
                </div>
            {else}
                <div class="card">
                    <div class="card-body text-center">
                        <div class="order-complete-icon mb-3" style="width:64px;height:64px;font-size:1.5rem;"><i class="bi bi-check2"></i></div>
                        <h5>{$LANG.invoicepaid|default:'Paid'}</h5>
                        {if $datepaid}<p class="text-muted small mb-0">{$LANG.invoicedatepaid|default:'Paid on'}: {$datepaid}</p>{/if}
                    </div>
                </div>
            {/if}
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
