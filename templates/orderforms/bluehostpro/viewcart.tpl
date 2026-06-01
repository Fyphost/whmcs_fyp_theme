{*
 * BlueHostPro - View Cart (Review Step)
 *}

<div class="order-stepper">
    <div class="order-step completed"><div class="step-bubble"><i class="bi bi-check"></i></div><div class="step-label">{$LANG.cartchooseproduct|default:'Choose'}</div></div>
    <div class="order-step completed"><div class="step-bubble"><i class="bi bi-check"></i></div><div class="step-label">{$LANG.configure|default:'Configure'}</div></div>
    <div class="order-step active"><div class="step-bubble">3</div><div class="step-label">{$LANG.cartreview|default:'Review'}</div></div>
    <div class="order-step"><div class="step-bubble">4</div><div class="step-label">{$LANG.checkout|default:'Checkout'}</div></div>
</div>

<h2 class="fw-800 mb-3">{$LANG.cartreviewdesc|default:'Review your order'}</h2>

{if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

<div class="row g-4">
    <div class="col-lg-8">

        {* Products *}
        {if $products && count($products) > 0}
            <h6 class="text-uppercase fw-700 small text-muted mb-2" style="letter-spacing:.05em;">{$LANG.cartproductdomains|default:'Products & Services'}</h6>
            {foreach from=$products item=product key=num}
                <div class="cart-item">
                    <div class="cart-item-icon"><i class="bi bi-hdd-stack"></i></div>
                    <div class="cart-item-body">
                        <div class="cart-item-name">{$product.productinfo.name|default:$product.name}</div>
                        {if $product.domain}<div class="cart-item-meta">{$product.domain} &middot; {$product.billingcycle}</div>{/if}
                        {if $product.configoptions}
                            <div class="text-muted small mt-1">
                                {foreach from=$product.configoptions item=opt}{$opt.optionname}: {$opt.selectedvalue}{if !$opt@last} &middot; {/if}{/foreach}
                            </div>
                        {/if}
                        <div class="cart-item-actions">
                            <a href="?a=confproduct&i={$num}"><i class="bi bi-pencil me-1"></i>{$LANG.cartedit|default:'Edit'}</a>
                            <a href="?a=remove&i={$num}" class="remove" data-cart-remove><i class="bi bi-x-circle me-1"></i>{$LANG.cartremove|default:'Remove'}</a>
                        </div>
                    </div>
                    <div class="cart-item-price">{$product.pricing.totaltodaytext|default:$product.pricing.recurring}</div>
                </div>
            {/foreach}
        {/if}

        {* Domains (standalone) *}
        {if $domains && count($domains) > 0}
            <h6 class="text-uppercase fw-700 small text-muted mt-4 mb-2" style="letter-spacing:.05em;">{$LANG.cartdomainsregister|default:'Domains'}</h6>
            {foreach from=$domains item=domain key=num}
                <div class="cart-item">
                    <div class="cart-item-icon"><i class="bi bi-globe"></i></div>
                    <div class="cart-item-body">
                        <div class="cart-item-name">{$domain.domain}</div>
                        <div class="cart-item-meta">
                            <span class="badge badge-info">{$domain.type|default:$LANG.domainregister}</span>
                            {$domain.regperiod} {$LANG.orderyears|default:'year(s)'}
                        </div>
                        <div class="cart-item-actions">
                            <a href="?a=confdomains" data-cart-remove="confdomains"><i class="bi bi-pencil me-1"></i>{$LANG.cartedit|default:'Edit'}</a>
                            <a href="?a=remove&domain={$num}" class="remove" data-cart-remove><i class="bi bi-x-circle me-1"></i>{$LANG.cartremove|default:'Remove'}</a>
                        </div>
                    </div>
                    <div class="cart-item-price">{$domain.price}</div>
                </div>
            {/foreach}
        {/if}

        {* Empty cart *}
        {if (!$products || count($products) == 0) && (!$domains || count($domains) == 0)}
            <div class="empty-state">
                <div class="empty-icon"><i class="bi bi-cart-x"></i></div>
                <h5>{$LANG.cartempty|default:'Your cart is empty'}</h5>
                <p>{$LANG.cartemptydesc|default:'Browse our products and add items to your cart to continue.'}</p>
                <a href="{$smarty.server.PHP_SELF}" class="btn btn-primary">{$LANG.cartbrowse|default:'Browse Products'}</a>
            </div>
        {/if}

        {if $products || $domains}
            <div class="d-flex justify-content-between flex-wrap gap-2 mt-4">
                <a href="{$smarty.server.PHP_SELF}" class="btn btn-outline-primary"><i class="bi bi-plus-circle me-1"></i>{$LANG.cartcontinueshopping|default:'Continue Shopping'}</a>
                <a href="{$smarty.server.PHP_SELF}?a=checkout" class="btn btn-primary btn-lg">
                    {$LANG.cartcheckout|default:'Checkout'} <i class="bi bi-arrow-right ms-1"></i>
                </a>
            </div>
        {/if}
    </div>

    <div class="col-lg-4">
        {include file="orderforms/bluehostpro/_sidebar_summary.tpl"}
    </div>
</div>
