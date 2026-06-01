{*
 * BlueHostPro - Configure Product
 *}

<div class="order-stepper">
    <div class="order-step completed"><div class="step-bubble"><i class="bi bi-check"></i></div><div class="step-label">{$LANG.cartchooseproduct|default:'Choose'}</div></div>
    <div class="order-step active"><div class="step-bubble">2</div><div class="step-label">{$LANG.configure|default:'Configure'}</div></div>
    <div class="order-step"><div class="step-bubble">3</div><div class="step-label">{$LANG.cartreview|default:'Review'}</div></div>
    <div class="order-step"><div class="step-bubble">4</div><div class="step-label">{$LANG.checkout|default:'Checkout'}</div></div>
</div>

<div class="d-flex align-items-center justify-content-between flex-wrap gap-2 mb-3">
    <div>
        <h2 class="fw-800 mb-1">{$LANG.configure|default:'Configure'} {$productinfo.name}</h2>
        <p class="text-muted mb-0">{$productinfo.description|truncate:160}</p>
    </div>
    <a href="{$smarty.server.PHP_SELF}?gid={$productinfo.gid}" class="btn btn-link p-0"><i class="bi bi-arrow-left me-1"></i>{$LANG.back|default:'Back'}</a>
</div>

{if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

<form method="post" action="{$smarty.server.PHP_SELF}?a=confproduct" class="needs-validation" novalidate>
    <input type="hidden" name="token" value="{$token}">
    <input type="hidden" name="i" value="{$i}">
    <input type="hidden" name="a" value="confproduct">

    <div class="row g-4">
        <div class="col-lg-8">

            {* Domain Section *}
            {if $productinfo.type eq 'hostingaccount' || $productinfo.type eq 'reselleraccount' || $productinfo.type eq 'server'}
            <div class="config-section">
                <h5><i class="bi bi-globe"></i> {$LANG.cartdomainconfiguration|default:'Domain Selection'}</h5>

                <div class="domain-option-tabs">
                    <div class="domain-tab {if $domainoption eq 'register' || !$domainoption}active{/if}" data-target="register">
                        <i class="bi bi-plus-circle"></i>
                        <div class="tab-title">{$LANG.cartregisterdomainchoice|default:'Register a new domain'}</div>
                    </div>
                    <div class="domain-tab {if $domainoption eq 'transfer'}active{/if}" data-target="transfer">
                        <i class="bi bi-arrow-left-right"></i>
                        <div class="tab-title">{$LANG.carttransferdomainchoice|default:'Transfer your domain'}</div>
                    </div>
                    <div class="domain-tab {if $domainoption eq 'owndomain'}active{/if}" data-target="owndomain">
                        <i class="bi bi-globe"></i>
                        <div class="tab-title">{$LANG.cartexistingdomainchoice|default:'I will use my existing domain'}</div>
                    </div>
                </div>

                <div class="domain-pane {if $domainoption neq 'register' && $domainoption}d-none{/if}" data-pane="register">
                    <input type="hidden" name="domainoption" value="register">
                    <div class="d-flex gap-2">
                        <span class="input-group-text">www.</span>
                        <input type="text" class="form-control" name="sld" value="{$sld|escape}" placeholder="yourdomain" required>
                        <select name="tld" class="form-select" style="max-width:150px;">
                            {foreach from=$registertlds item=tld}<option value="{$tld}" {if $selectedtld eq $tld}selected{/if}>{$tld}</option>{/foreach}
                        </select>
                    </div>
                </div>

                <div class="domain-pane {if $domainoption neq 'transfer'}d-none{/if}" data-pane="transfer">
                    <input type="hidden" name="domainoption" value="transfer">
                    <div class="d-flex gap-2">
                        <span class="input-group-text">www.</span>
                        <input type="text" class="form-control" name="transfersld" value="{$sld|escape}" placeholder="yourdomain">
                        <select name="transfertld" class="form-select" style="max-width:150px;">
                            {foreach from=$transfertlds item=tld}<option value="{$tld}">{$tld}</option>{/foreach}
                        </select>
                    </div>
                </div>

                <div class="domain-pane {if $domainoption neq 'owndomain'}d-none{/if}" data-pane="owndomain">
                    <input type="hidden" name="domainoption" value="owndomain">
                    <div class="d-flex gap-2">
                        <span class="input-group-text">www.</span>
                        <input type="text" class="form-control" name="incsld" value="{$sld|escape}" placeholder="yourdomain.com">
                    </div>
                    <small class="text-muted mt-2 d-block">{$LANG.cartexistingdomainchoiceexplain|default:'Make sure to update your nameservers to point to our hosting.'}</small>
                </div>
            </div>
            {/if}

            {* Configurable Options *}
            {if $configurableoptions}
            <div class="config-section">
                <h5><i class="bi bi-sliders"></i> {$LANG.configurableoptions|default:'Configurable Options'}</h5>
                {foreach from=$configurableoptions item=configoption}
                    <div class="mb-3">
                        <label class="form-label fw-700">{$configoption.optionname}</label>

                        {if $configoption.optiontype eq 1}
                            {* Dropdown *}
                            <select name="configoption[{$configoption.id}]" class="form-select">
                                {foreach from=$configoption.options item=options}
                                    <option value="{$options.id}" {if $options.id eq $configoption.selectedvalue}selected{/if}>{$options.name} {if $options.recurring}{$options.recurring}{/if}</option>
                                {/foreach}
                            </select>
                        {elseif $configoption.optiontype eq 2}
                            {* Radio *}
                            {foreach from=$configoption.options item=options}
                                <div class="config-option {if $options.id eq $configoption.selectedvalue}selected{/if}">
                                    <label>
                                        <span><input type="radio" class="form-check-input me-2" name="configoption[{$configoption.id}]" value="{$options.id}" {if $options.id eq $configoption.selectedvalue}checked{/if}> <span class="opt-name">{$options.name}</span></span>
                                        {if $options.recurring}<span class="opt-price">{$options.recurring}</span>{/if}
                                    </label>
                                </div>
                            {/foreach}
                        {elseif $configoption.optiontype eq 3}
                            {* Yes/No *}
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" name="configoption[{$configoption.id}]" value="1" {if $configoption.selectedqty}checked{/if}>
                                <label class="form-check-label">{foreach from=$configoption.options item=options}{$options.name} {if $options.recurring}<span class="text-primary fw-700">{$options.recurring}</span>{/if}{/foreach}</label>
                            </div>
                        {elseif $configoption.optiontype eq 4}
                            {* Quantity *}
                            <input type="number" class="form-control" name="configoption[{$configoption.id}]" value="{$configoption.selectedqty|default:0}" min="{$configoption.qtyminimum|default:0}" max="{$configoption.qtymaximum|default:9999}">
                            {foreach from=$configoption.options item=options}<small class="text-muted">{$options.name} - {$options.recurring}</small>{/foreach}
                        {/if}
                    </div>
                {/foreach}
            </div>
            {/if}

            {* Billing Cycle *}
            <div class="config-section">
                <h5><i class="bi bi-calendar-check"></i> {$LANG.orderbillingcycle|default:'Billing Cycle'}</h5>
                <div class="cycle-picker">
                    {if $pricing.monthly}<div class="cycle-option {if $billingcycle eq 'monthly'}selected{/if}"><label><input type="radio" name="billingcycle" value="monthly" {if $billingcycle eq 'monthly'}checked{/if} class="d-none"><div class="term-name">{$LANG.orderpaymenttermmonthly|default:'Monthly'}</div><div class="term-price">{$pricing.monthly}</div></label></div>{/if}
                    {if $pricing.quarterly}<div class="cycle-option {if $billingcycle eq 'quarterly'}selected{/if}"><label><input type="radio" name="billingcycle" value="quarterly" {if $billingcycle eq 'quarterly'}checked{/if} class="d-none"><div class="term-name">{$LANG.orderpaymenttermquarterly|default:'Quarterly'}</div><div class="term-price">{$pricing.quarterly}</div></label></div>{/if}
                    {if $pricing.semiannually}<div class="cycle-option {if $billingcycle eq 'semiannually'}selected{/if}"><label><input type="radio" name="billingcycle" value="semiannually" {if $billingcycle eq 'semiannually'}checked{/if} class="d-none"><div class="term-name">{$LANG.orderpaymenttermsemiannually|default:'Semi-Annual'}</div><div class="term-price">{$pricing.semiannually}</div></label></div>{/if}
                    {if $pricing.annually}<div class="cycle-option {if $billingcycle eq 'annually'}selected{/if}"><span class="save-tag">-20%</span><label><input type="radio" name="billingcycle" value="annually" {if $billingcycle eq 'annually'}checked{/if} class="d-none"><div class="term-name">{$LANG.orderpaymenttermannually|default:'Annual'}</div><div class="term-price">{$pricing.annually}</div></label></div>{/if}
                    {if $pricing.biennially}<div class="cycle-option {if $billingcycle eq 'biennially'}selected{/if}"><span class="save-tag">-30%</span><label><input type="radio" name="billingcycle" value="biennially" {if $billingcycle eq 'biennially'}checked{/if} class="d-none"><div class="term-name">{$LANG.orderpaymenttermbiennially|default:'2 Years'}</div><div class="term-price">{$pricing.biennially}</div></label></div>{/if}
                    {if $pricing.triennially}<div class="cycle-option {if $billingcycle eq 'triennially'}selected{/if}"><span class="save-tag">-40%</span><label><input type="radio" name="billingcycle" value="triennially" {if $billingcycle eq 'triennially'}checked{/if} class="d-none"><div class="term-name">{$LANG.orderpaymenttermtriennially|default:'3 Years'}</div><div class="term-price">{$pricing.triennially}</div></label></div>{/if}
                </div>
            </div>

            {* Custom Fields *}
            {if $customfields}
            <div class="config-section">
                <h5><i class="bi bi-list-check"></i> {$LANG.additionalrequiredinfo|default:'Additional Information'}</h5>
                {foreach from=$customfields item=customfield}
                    <div class="mb-3">
                        <label class="form-label">{$customfield.name}</label>
                        {$customfield.input}
                        {if $customfield.description}<div class="form-text">{$customfield.description}</div>{/if}
                    </div>
                {/foreach}
            </div>
            {/if}

            {* Addons *}
            {if $addons}
            <div class="config-section">
                <h5><i class="bi bi-plus-square"></i> {$LANG.cartaddons|default:'Available Add-ons'}</h5>
                {foreach from=$addons item=addon}
                    <div class="config-option {if $addon.checked}selected{/if}">
                        <label>
                            <span><input type="checkbox" class="form-check-input me-2" name="addons[{$addon.id}]" value="1" {if $addon.checked}checked{/if}> <span class="opt-name">{$addon.name}</span><br><small class="text-muted">{$addon.description}</small></span>
                            <span class="opt-price">{$addon.pricing}</span>
                        </label>
                    </div>
                {/foreach}
            </div>
            {/if}

            <button type="submit" class="btn btn-primary btn-lg w-100">
                {$LANG.cartcontinue|default:'Continue'} <i class="bi bi-arrow-right ms-1"></i>
            </button>
        </div>

        <div class="col-lg-4">
            {include file="orderforms/bluehostpro/_sidebar_summary.tpl"}
        </div>
    </div>
</form>
