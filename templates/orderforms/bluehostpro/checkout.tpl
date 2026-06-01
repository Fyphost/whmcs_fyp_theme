{*
 * BlueHostPro - Checkout
 *}

<div class="order-stepper">
    <div class="order-step completed"><div class="step-bubble"><i class="bi bi-check"></i></div><div class="step-label">{$LANG.cartchooseproduct|default:'Choose'}</div></div>
    <div class="order-step completed"><div class="step-bubble"><i class="bi bi-check"></i></div><div class="step-label">{$LANG.configure|default:'Configure'}</div></div>
    <div class="order-step completed"><div class="step-bubble"><i class="bi bi-check"></i></div><div class="step-label">{$LANG.cartreview|default:'Review'}</div></div>
    <div class="order-step active"><div class="step-bubble">4</div><div class="step-label">{$LANG.checkout|default:'Checkout'}</div></div>
</div>

<h2 class="fw-800 mb-3">{$LANG.checkoutheader|default:'Complete your order'}</h2>

{if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

<form method="post" action="{$smarty.server.PHP_SELF}?a=checkout" id="frmCheckout" class="needs-validation" novalidate>
    <input type="hidden" name="token" value="{$token}">

    <div class="row g-4">
        <div class="col-lg-8">

            {* Account *}
            {if !$loggedin}
            <div class="config-section">
                <h5><i class="bi bi-person"></i> {$LANG.checkoutyouraccount|default:'Your Account'}</h5>

                <ul class="nav nav-tabs mb-3">
                    <li class="nav-item"><a class="nav-link {if !$ssub}active{/if}" data-bs-toggle="tab" href="#tab-existing">{$LANG.existingclientloginbtn|default:'Existing Customer'}</a></li>
                    <li class="nav-item"><a class="nav-link {if $ssub eq 'new'}active{/if}" data-bs-toggle="tab" href="#tab-new">{$LANG.newcustomer|default:'New Customer'}</a></li>
                </ul>

                <div class="tab-content">
                    <div class="tab-pane fade {if !$ssub}show active{/if}" id="tab-existing">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.loginemail}</label>
                                <input type="email" name="loginemail" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.loginpassword}</label>
                                <input type="password" name="loginpassword" class="form-control">
                            </div>
                        </div>
                    </div>

                    <div class="tab-pane fade {if $ssub eq 'new'}show active{/if}" id="tab-new">
                        <input type="hidden" name="ssub" value="new">

                        <h6 class="fw-700 mb-3 small text-uppercase text-muted" style="letter-spacing:.05em;">{$LANG.personalinformation|default:'Personal Information'}</h6>
                        <div class="row g-3 mb-3">
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareafirstname}</label><input type="text" name="firstname" class="form-control" required value="{$clientfirstname|escape}"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientarealastname}</label><input type="text" name="lastname" class="form-control" required value="{$clientlastname|escape}"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareaemail}</label><input type="email" name="email" class="form-control" required value="{$clientemail|escape}"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareaphonenumber}</label><input type="tel" name="phonenumber" class="form-control" value="{$clientphonenumber|escape}"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareacompanyname}</label><input type="text" name="companyname" class="form-control" value="{$clientcompanyname|escape}"></div>
                        </div>

                        <h6 class="fw-700 mb-3 small text-uppercase text-muted" style="letter-spacing:.05em;">{$LANG.billingaddress|default:'Billing Address'}</h6>
                        <div class="row g-3 mb-3">
                            <div class="col-12"><label class="form-label">{$LANG.clientareaaddress1}</label><input type="text" name="address1" class="form-control" required value="{$clientaddress1|escape}"></div>
                            <div class="col-md-4"><label class="form-label">{$LANG.clientareacity}</label><input type="text" name="city" class="form-control" required value="{$clientcity|escape}"></div>
                            <div class="col-md-4"><label class="form-label">{$LANG.clientareastate}</label><input type="text" name="state" class="form-control" required value="{$clientstate|escape}"></div>
                            <div class="col-md-4"><label class="form-label">{$LANG.clientareapostcode}</label><input type="text" name="postcode" class="form-control" required value="{$clientpostcode|escape}"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareacountry}</label>
                                <select name="country" class="form-select" required>
                                    {if $countries}{foreach from=$countries item=name key=code}<option value="{$code}" {if $clientcountry eq $code}selected{/if}>{$name}</option>{/foreach}{/if}
                                </select>
                            </div>
                        </div>

                        <h6 class="fw-700 mb-3 small text-uppercase text-muted" style="letter-spacing:.05em;">{$LANG.passwordsection|default:'Account Security'}</h6>
                        <div class="row g-3">
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareapassword}</label><input type="password" name="password" class="form-control" required minlength="8" autocomplete="new-password"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareaconfirmpassword}</label><input type="password" name="password2" class="form-control" required minlength="8" autocomplete="new-password"></div>
                        </div>
                    </div>
                </div>
            </div>
            {/if}

            {* Payment Method *}
            <div class="config-section">
                <h5><i class="bi bi-credit-card"></i> {$LANG.orderpaymentmethod|default:'Payment Method'}</h5>
                <div class="payment-method-list">
                    {foreach from=$gateways item=gateway}
                        <div class="payment-method {if $paymentmethod eq $gateway.sysname}selected{/if}">
                            <label class="d-block">
                                <input type="radio" name="paymentmethod" value="{$gateway.sysname}" {if $paymentmethod eq $gateway.sysname}checked{/if} class="d-none">
                                <div class="pm-icon">
                                    {if $gateway.sysname eq 'paypal'}<i class="bi bi-paypal"></i>
                                    {elseif $gateway.sysname eq 'stripe'}<i class="bi bi-credit-card-2-front"></i>
                                    {elseif strstr($gateway.sysname, 'crypto')}<i class="bi bi-currency-bitcoin"></i>
                                    {elseif $gateway.sysname eq 'banktransfer'}<i class="bi bi-bank"></i>
                                    {else}<i class="bi bi-credit-card"></i>{/if}
                                </div>
                                <div class="pm-name">{$gateway.name}</div>
                            </label>
                        </div>
                    {/foreach}
                </div>

                {if $ccinputrequired}
                <div class="mt-4">
                    <h6 class="fw-700 mb-3 small">{$LANG.orderccdetails|default:'Card Details'}</h6>
                    <div class="row g-3">
                        <div class="col-md-12"><label class="form-label">{$LANG.creditcardcardnumber|default:'Card Number'}</label><input type="text" name="ccnumber" class="form-control" autocomplete="cc-number" placeholder="1234 5678 9012 3456"></div>
                        <div class="col-md-4"><label class="form-label">{$LANG.creditcardexpirydate|default:'Expiry'}</label><input type="text" name="ccexp" class="form-control" placeholder="MM/YY" autocomplete="cc-exp"></div>
                        <div class="col-md-4"><label class="form-label">{$LANG.creditcardcvv|default:'CVV'}</label><input type="text" name="cccvv" class="form-control" autocomplete="cc-csc"></div>
                        <div class="col-md-4"><label class="form-label">{$LANG.creditcardcardholder|default:'Cardholder'}</label><input type="text" name="ccname" class="form-control" autocomplete="cc-name"></div>
                    </div>
                </div>
                {/if}
            </div>

            {* Notes *}
            <div class="config-section">
                <h5><i class="bi bi-chat-text"></i> {$LANG.ordernotes|default:'Additional Notes'} <span class="text-muted small">({$LANG.optional|default:'optional'})</span></h5>
                <textarea name="customer_notes" class="form-control" rows="3" placeholder="{$LANG.ordernotesplaceholder|default:'Any special requirements or notes for our team'}">{$customer_notes|escape}</textarea>
            </div>

            {* Terms *}
            <div class="config-section">
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="accepttos" id="accepttos" value="1" required>
                    <label class="form-check-label" for="accepttos">
                        {$LANG.cartreadandagreetotos|default:'I have read and agree to the'} <a href="#" target="_blank">{$LANG.cartterms|default:'Terms of Service'}</a>
                    </label>
                </div>
            </div>

            <button type="submit" class="btn btn-primary btn-lg w-100">
                <i class="bi bi-shield-check me-1"></i> {$LANG.cartcompleteorder|default:'Complete Order'}
            </button>

            <p class="text-center text-muted small mt-3">
                <i class="bi bi-shield-lock me-1"></i> {$LANG.checkoutsecure|default:'Your information is encrypted and protected with 256-bit SSL.'}
            </p>
        </div>

        <div class="col-lg-4">
            {include file="orderforms/bluehostpro/_sidebar_summary.tpl"}
        </div>
    </div>
</form>
