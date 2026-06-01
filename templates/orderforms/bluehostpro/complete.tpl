{*
 * BlueHostPro - Order Complete
 *}

<div class="row justify-content-center">
    <div class="col-lg-8 col-xl-7">
        <div class="order-complete-card">
            <div class="order-complete-icon"><i class="bi bi-check2"></i></div>
            <h2>{$LANG.invoicepaymentsuccessconfirmation|default:'Order Confirmed!'}</h2>
            <p class="lead text-muted mb-4">{$LANG.orderconfirmationdesc|default:'Thank you for your order. We have emailed you a confirmation receipt.'}</p>

            {if $ordernumber}
            <div class="row g-3 mb-3">
                <div class="col-md-6">
                    <div class="bg-soft rounded-3 p-3">
                        <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.ordernumber|default:'Order #'}</small>
                        <div class="h5 fw-800 mb-0">{$ordernumber}</div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="bg-soft rounded-3 p-3">
                        <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.invoicenumber|default:'Invoice #'}</small>
                        <div class="h5 fw-800 mb-0"><a href="{$WEB_ROOT}/viewinvoice.php?id={$invoiceid}" class="text-decoration-none">{$invoicenum|default:$invoiceid}</a></div>
                    </div>
                </div>
            </div>
            {/if}

            {if $totaldue}
            <div class="alert alert-info">
                <strong>{$LANG.invoicebalance|default:'Amount Paid'}:</strong> {$totaldue}
            </div>
            {/if}

            <div class="order-summary-box">
                <h6 class="fw-700 mb-3">{$LANG.cartwhatsnext|default:'What happens next?'}</h6>
                <ul class="list-unstyled small mb-0">
                    <li class="mb-2"><i class="bi bi-1-circle-fill text-primary me-2"></i> Your order is being processed and will be activated shortly.</li>
                    <li class="mb-2"><i class="bi bi-2-circle-fill text-primary me-2"></i> You'll receive welcome emails with login credentials.</li>
                    <li class="mb-2"><i class="bi bi-3-circle-fill text-primary me-2"></i> You can manage everything from your client area.</li>
                </ul>
            </div>

            <div class="d-flex justify-content-center gap-2 mt-4 flex-wrap">
                <a href="{$WEB_ROOT}/clientarea.php" class="btn btn-primary"><i class="bi bi-grid-3x3-gap me-1"></i> {$LANG.clientareanavhome|default:'Go to Dashboard'}</a>
                {if $invoiceid}<a href="{$WEB_ROOT}/viewinvoice.php?id={$invoiceid}" class="btn btn-outline-primary"><i class="bi bi-receipt me-1"></i> {$LANG.invoicesview|default:'View Invoice'}</a>{/if}
                <a href="{$WEB_ROOT}/cart.php" class="btn btn-outline-primary"><i class="bi bi-plus-circle me-1"></i> {$LANG.placenewordr|default:'Place Another Order'}</a>
            </div>
        </div>
    </div>
</div>
