{include file="$template/header.tpl"}

<section class="auth-wrapper">
    <div class="container">
        <div class="auth-card" style="max-width: 720px;">
            <div class="text-center mb-4">
                <a href="{$WEB_ROOT}/">
                    <img src="{$WEB_ROOT}/templates/{$template}/assets/images/logo.svg" alt="{$companyname}" height="40">
                </a>
            </div>

            <h2>{$LANG.registertitle|default:'Create your account'}</h2>
            <p class="lead">{$LANG.clientregisterintro|default:'Get started in a few minutes. No credit card required.'}</p>

            {if $errormessage}
                <div class="alert alert-danger">
                    <i class="bi bi-exclamation-triangle-fill me-1"></i> {$errormessage}
                </div>
            {/if}

            <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                <input type="hidden" name="token" value="{$token}">
                <input type="hidden" name="sub" value="register">

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label" for="firstname">{$LANG.clientareafirstname}</label>
                        <input type="text" class="form-control" name="firstname" id="firstname" required value="{$clientfirstname|escape}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="lastname">{$LANG.clientarealastname}</label>
                        <input type="text" class="form-control" name="lastname" id="lastname" required value="{$clientlastname|escape}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="email">{$LANG.clientareaemail}</label>
                        <input type="email" class="form-control" name="email" id="email" required value="{$clientemail|escape}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="phonenumber">{$LANG.clientareaphonenumber}</label>
                        <input type="tel" class="form-control" name="phonenumber" id="phonenumber" value="{$clientphonenumber|escape}">
                    </div>

                    <div class="col-md-12">
                        <label class="form-label" for="companyname">{$LANG.clientareacompanyname} <span class="text-muted">({$LANG.optional|default:'optional'})</span></label>
                        <input type="text" class="form-control" name="companyname" id="companyname" value="{$clientcompanyname|escape}">
                    </div>

                    <div class="col-md-12">
                        <label class="form-label" for="address1">{$LANG.clientareaaddress1}</label>
                        <input type="text" class="form-control" name="address1" id="address1" required value="{$clientaddress1|escape}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="city">{$LANG.clientareacity}</label>
                        <input type="text" class="form-control" name="city" id="city" required value="{$clientcity|escape}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="state">{$LANG.clientareastate}</label>
                        <input type="text" class="form-control" name="state" id="state" required value="{$clientstate|escape}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="postcode">{$LANG.clientareapostcode}</label>
                        <input type="text" class="form-control" name="postcode" id="postcode" required value="{$clientpostcode|escape}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="country">{$LANG.clientareacountry}</label>
                        <select name="country" id="country" class="form-select" required>
                            {if $countries}
                                {foreach from=$countries item=country_name key=country_code}
                                    <option value="{$country_code}" {if $clientcountry eq $country_code}selected{/if}>{$country_name}</option>
                                {/foreach}
                            {else}
                                <option value="US">United States</option>
                            {/if}
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="password">{$LANG.clientareapassword}</label>
                        <div class="input-group">
                            <input type="password" class="form-control" name="password" id="password" autocomplete="new-password" required minlength="8">
                            <button type="button" class="btn btn-outline-secondary" data-toggle-password="#password" tabindex="-1" aria-label="Toggle password"><i class="bi bi-eye"></i></button>
                        </div>
                        <div class="form-text">{$LANG.pwstrength|default:'Use at least 8 characters with letters, numbers and symbols.'}</div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="password2">{$LANG.clientareaconfirmpassword}</label>
                        <input type="password" class="form-control" name="password2" id="password2" autocomplete="new-password" required minlength="8">
                    </div>

                    {if $customfields}
                    <div class="col-12">
                        <hr class="my-2">
                        <h6 class="fw-700 mb-3">{$LANG.additionalinformation|default:'Additional Information'}</h6>
                        {foreach from=$customfields item=customfield}
                            <div class="mb-3">
                                <label class="form-label">{$customfield.name}</label>
                                {$customfield.input}
                                {if $customfield.description}<div class="form-text">{$customfield.description}</div>{/if}
                            </div>
                        {/foreach}
                    </div>
                    {/if}

                    {if $securityquestions && count($securityquestions) > 0}
                    <div class="col-md-7">
                        <label class="form-label" for="securityqid">{$LANG.securityquestion}</label>
                        <select name="securityqid" id="securityqid" class="form-select">
                            {foreach from=$securityquestions item=question}
                                <option value="{$question.id}">{$question.question}</option>
                            {/foreach}
                        </select>
                    </div>
                    <div class="col-md-5">
                        <label class="form-label" for="securityqans">{$LANG.securityanswer}</label>
                        <input type="text" class="form-control" name="securityqans" id="securityqans">
                    </div>
                    {/if}

                    {if $captcha}
                    <div class="col-12">{include file="$template/includes/captcha.tpl"}</div>
                    {/if}

                    <div class="col-12">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="accepttos" id="accepttos" required>
                            <label class="form-check-label" for="accepttos">
                                {$LANG.cartreadandagreetotos|default:'I have read and agree to the'} <a href="#" target="_blank">{$LANG.cartterms|default:'Terms of Service'}</a>
                            </label>
                        </div>
                    </div>

                    <div class="col-12">
                        <button type="submit" class="btn btn-primary btn-lg w-100">
                            {$LANG.createaccount|default:'Create Account'} <i class="bi bi-arrow-right ms-1"></i>
                        </button>
                    </div>

                    <div class="col-12 text-center text-muted small">
                        {$LANG.alreadyHaveAccount|default:'Already have an account?'} <a href="{$WEB_ROOT}/login.php">{$LANG.login}</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
