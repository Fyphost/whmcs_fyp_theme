{*
 * BlueHostPro Order Form - Product Selection
 *}

{* Order stepper *}
<div class="order-stepper">
    <div class="order-step active"><div class="step-bubble">1</div><div class="step-label">{$LANG.cartchooseproduct|default:'Choose Product'}</div></div>
    <div class="order-step"><div class="step-bubble">2</div><div class="step-label">{$LANG.configure|default:'Configure'}</div></div>
    <div class="order-step"><div class="step-bubble">3</div><div class="step-label">{$LANG.cartreview|default:'Review'}</div></div>
    <div class="order-step"><div class="step-bubble">4</div><div class="step-label">{$LANG.checkout|default:'Checkout'}</div></div>
</div>

<div class="text-center mb-4">
    <h2 class="fw-800 mb-2">{$pagetitle|default:$productGroup.name|default:'Choose Your Plan'}</h2>
    <p class="text-muted">{$productGroup.headline|default:'Select the plan that best fits your needs. Upgrade or downgrade any time.'}</p>
</div>

{if $errormessage}
    <div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>
{/if}

{* Billing cycle selector *}
<div class="text-center">
    <div class="billing-toggle">
        <button type="button" class="active" data-cycle="monthly">{$LANG.orderpaymenttermmonthly|default:'Monthly'}</button>
        <button type="button" data-cycle="quarterly">{$LANG.orderpaymenttermquarterly|default:'Quarterly'}</button>
        <button type="button" data-cycle="semiannually">{$LANG.orderpaymenttermsemiannually|default:'Semi-Annual'}</button>
        <button type="button" data-cycle="annually">{$LANG.orderpaymenttermannually|default:'Annual'} <span class="save-badge">-20%</span></button>
        <button type="button" data-cycle="biennially">{$LANG.orderpaymenttermbiennially|default:'Biennial'}</button>
    </div>
</div>

{* Product Cards *}
<div class="row g-4">
    {if $products}
        {foreach from=$products item=product}
            <div class="col-md-6 col-xl-4">
                <div class="product-card h-100">
                    {if $product.featured}<div class="product-tag">{$LANG.recommended|default:'Most Popular'}</div>{/if}

                    <h4>{$product.name}</h4>
                    {if $product.description}
                        <p class="product-desc">{$product.description|truncate:120}</p>
                    {/if}

                    <div class="price-block">
                        <div class="price">
                            {if $product.pricing.minprice}
                                {$product.pricing.minprice.prefix|default:''}{$product.pricing.minprice.price|default:$product.pricing.minprice}
                            {else}
                                {$product.pricing.monthly|default:$product.pricing.annually}
                            {/if}
                        </div>
                        <div class="term">/{if $product.pricing.minprice.cycle}{$product.pricing.minprice.cycle}{else}mo{/if}</div>
                    </div>

                    {if $product.features}
                        <ul class="product-features">
                            {foreach from=$product.features item=feature}
                                <li><i class="bi bi-check2-circle"></i> {$feature}</li>
                            {/foreach}
                        </ul>
                    {else}
                        <ul class="product-features">
                            <li><i class="bi bi-check2-circle"></i> NVMe SSD Storage</li>
                            <li><i class="bi bi-check2-circle"></i> Unmetered Bandwidth</li>
                            <li><i class="bi bi-check2-circle"></i> Free SSL Certificate</li>
                            <li><i class="bi bi-check2-circle"></i> Daily Backups</li>
                            <li><i class="bi bi-check2-circle"></i> 24/7 Support</li>
                        </ul>
                    {/if}

                    <a href="{$smarty.server.PHP_SELF}?a=add&pid={$product.pid}" class="btn btn-primary w-100">
                        {$LANG.orderbutton|default:'Order Now'} <i class="bi bi-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
        {/foreach}
    {else}
        <div class="col-12">
            <div class="empty-state">
                <div class="empty-icon"><i class="bi bi-box"></i></div>
                <h5>{$LANG.cartnoproductsavailable|default:'No products available'}</h5>
                <p class="text-muted">{$LANG.cartcontactus|default:'Please contact us if you need help.'}</p>
                <a href="{$WEB_ROOT}/contact.php" class="btn btn-primary">{$LANG.contactus}</a>
            </div>
        </div>
    {/if}
</div>

{* Group Navigation *}
{if $productGroups && count($productGroups) > 1}
<div class="text-center mt-5">
    <h6 class="text-muted mb-3 small fw-700 text-uppercase" style="letter-spacing:.05em;">{$LANG.cartothergroups|default:'Browse other product categories'}</h6>
    <div class="d-flex flex-wrap gap-2 justify-content-center">
        {foreach from=$productGroups item=group}
            <a href="{$smarty.server.PHP_SELF}?gid={$group.id}" class="btn btn-outline-primary btn-sm {if $group.id eq $currentgroupid}active{/if}">{$group.name}</a>
        {/foreach}
    </div>
</div>
{/if}
