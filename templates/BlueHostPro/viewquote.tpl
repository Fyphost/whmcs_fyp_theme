{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.quotenumber|default:'Quote'} #{$quoteid}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php?action=quotes">{$LANG.quotes|default:'Quotes'}</a></li>
                <li class="breadcrumb-item active">#{$quoteid}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container py-4">
    <div class="card">
        <div class="card-body p-4">
            <div class="d-flex justify-content-between align-items-start mb-4 pb-4 border-bottom">
                <div>
                    <h4>{$subject|escape}</h4>
                    <span class="badge badge-info">{$stage}</span>
                </div>
                <div class="text-end small text-muted">
                    {$LANG.quotedatecreated|default:'Created'}: {$datecreated}<br>
                    {$LANG.quotevaliduntil|default:'Valid Until'}: {$validuntil}
                </div>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-md-6">
                    <small class="text-muted text-uppercase fw-700">{$LANG.invoicedto|default:'Customer'}</small>
                    <div>{$firstname} {$lastname}{if $companyname}<br>{$companyname}{/if}<br>{$email}</div>
                </div>
                <div class="col-md-6 text-md-end">
                    <small class="text-muted text-uppercase fw-700">{$LANG.quotefrom|default:'From'}</small>
                    <div>{$companyname}</div>
                </div>
            </div>

            <table class="table mb-4">
                <thead>
                    <tr>
                        <th>{$LANG.invoicedescription|default:'Description'}</th>
                        <th class="text-center">Qty</th>
                        <th class="text-end">{$LANG.invoiceunitprice|default:'Unit Price'}</th>
                        <th class="text-end">{$LANG.invoicelineitemtotal|default:'Total'}</th>
                    </tr>
                </thead>
                <tbody>
                {foreach from=$lineitems item=item}
                    <tr>
                        <td>{$item.description|nl2br}</td>
                        <td class="text-center">{$item.quantity}</td>
                        <td class="text-end">{$item.unitprice}</td>
                        <td class="text-end">{$item.total}</td>
                    </tr>
                {/foreach}
                </tbody>
            </table>

            <div class="row justify-content-end">
                <div class="col-md-5">
                    <div class="cart-line"><span class="label">{$LANG.invoicessubtotal|default:'Subtotal'}</span><span class="value">{$subtotal}</span></div>
                    {if $tax > 0}<div class="cart-line"><span class="label">{$taxname} ({$taxrate}%)</span><span class="value">{$tax}</span></div>{/if}
                    <div class="cart-total"><span class="label">{$LANG.invoicestotal|default:'Total'}</span><span class="value">{$total}</span></div>
                </div>
            </div>

            {if $proposal}
                <hr class="my-4">
                <h6 class="fw-700">{$LANG.proposal|default:'Proposal'}</h6>
                <div class="small">{$proposal|nl2br}</div>
            {/if}

            {if $stage eq 'Delivered' || $stage eq 'Sent'}
                <hr class="my-4">
                <div class="d-flex gap-2">
                    <form method="post" action="{$smarty.server.PHP_SELF}?id={$quoteid}">
                        <input type="hidden" name="acceptquote" value="true">
                        <input type="hidden" name="token" value="{$token}">
                        <button type="submit" class="btn btn-primary"><i class="bi bi-check2 me-1"></i>{$LANG.quoteaccept|default:'Accept Quote'}</button>
                    </form>
                    <a href="{$WEB_ROOT}/dl.php?type=q&id={$quoteid}" class="btn btn-outline-primary"><i class="bi bi-download me-1"></i>{$LANG.quotedownload|default:'Download PDF'}</a>
                </div>
            {/if}
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
