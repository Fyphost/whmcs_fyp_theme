{* BlueHostPro - Cart Summary Sidebar Component *}
<div class="cart-sidebar">
    <h5>{$LANG.ordersummary|default:'Order Summary'}</h5>

    {if $products}
        {foreach from=$products item=product}
            <div class="cart-item p-2 mb-2">
                <div class="cart-item-icon"><i class="bi bi-hdd-stack"></i></div>
                <div class="cart-item-body">
                    <div class="cart-item-name small">{$product.productinfo.name|default:$product.name}</div>
                    {if $product.domain}<div class="cart-item-meta">{$product.domain}</div>{/if}
                </div>
                <div class="cart-item-price small">{$product.pricing.totaltodaytext|default:$product.pricing.recurring}</div>
            </div>
        {/foreach}
    {else}
        {* Single product configure mode *}
        {if $productinfo}
            <div class="cart-line"><span class="label">{$productinfo.name}</span><span class="value">{$pricing.{$billingcycle}|default:$pricing.monthly}</span></div>
            {if $sld && $tld}<div class="cart-line"><span class="label">{$sld}{$tld}</span><span class="value">{$domainprice}</span></div>{/if}
        {/if}
    {/if}

    <div class="cart-line"><span class="label">{$LANG.ordersubtotal|default:'Subtotal'}</span><span class="value">{$subtotal|default:'$0.00'}</span></div>
    {if $discount}<div class="cart-line"><span class="label">{$LANG.orderdiscount|default:'Discount'}</span><span class="value text-success">-{$discount}</span></div>{/if}
    {if $taxtotal}<div class="cart-line"><span class="label">{$taxname|default:'Tax'}</span><span class="value">{$taxtotal}</span></div>{/if}
    <div class="cart-total">
        <span class="label">{$LANG.ordertotalduetoday|default:'Total Due Today'}</span>
        <span class="value">{$totaltoday|default:$total|default:'$0.00'}</span>
    </div>

    {if $totalrecurring}
        <div class="text-muted text-sm mt-2 text-center">
            {$LANG.orderrecurring|default:'Then'} {$totalrecurring} {$LANG.orderpaymentterm|default:'per cycle'}
        </div>
    {/if}

    {* Promo Code *}
    <div class="promo-code-box mt-3">
        <label class="form-label small fw-700"><i class="bi bi-tag me-1 text-primary"></i>{$LANG.orderpromotioncode|default:'Promo Code'}</label>
        <div class="input-group">
            <input type="text" class="form-control form-control-sm" id="promoCodeInput" name="promocode_input" value="{$promocode|escape}" placeholder="Enter code">
            <button class="btn btn-outline-primary btn-sm" id="applyPromoCode" type="button">{$LANG.cartapplypromo|default:'Apply'}</button>
        </div>
        <div id="promoCodeMessage"></div>
        {if $promotioncode}
            <div class="alert alert-success p-2 small mt-2 mb-0"><i class="bi bi-check2 me-1"></i> Code {$promotioncode} applied</div>
        {/if}
    </div>
</div>
