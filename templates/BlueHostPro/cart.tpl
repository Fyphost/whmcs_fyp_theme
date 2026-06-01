{*
 * Master Cart Loader - delegates to step-specific templates
 * Handled at the order form level (templates/orderforms/bluehostpro)
 *}
{include file="$template/header.tpl"}

<div class="orderform-page">
    <div class="container">
        {if $templatefile}
            {include file="orderforms/bluehostpro/`$templatefile`.tpl"}
        {else}
            {include file="orderforms/bluehostpro/products.tpl"}
        {/if}
    </div>
</div>

{include file="$template/footer.tpl"}
