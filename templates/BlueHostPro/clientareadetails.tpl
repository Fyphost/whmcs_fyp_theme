{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.clientareanavdetails|default:'My Profile'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.clientareanavdetails}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            {if $successful}
                <div class="alert alert-success alert-dismissible alert-auto-dismiss">
                    <i class="bi bi-check2-circle me-1"></i> {$LANG.changessavedsuccessfully|default:'Your changes have been saved.'}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            {/if}

            {if $errormessage}
                <div class="alert alert-danger">
                    <ul class="mb-0">{$errormessage}</ul>
                </div>
            {/if}

            <div class="card">
                <div class="card-header">
                    <h5 class="card-title mb-0"><i class="bi bi-person-circle text-primary me-1"></i> {$LANG.clientareanavdetails}</h5>
                </div>
                <div class="card-body">
                    <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                        <input type="hidden" name="token" value="{$token}">
                        <input type="hidden" name="sub" value="save">

                        <h6 class="fw-700 mb-3">{$LANG.personalinformation|default:'Personal Information'}</h6>
                        <div class="row g-3 mb-4">
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.clientareafirstname}</label>
                                <input type="text" class="form-control" name="firstname" value="{$clientsdetails.firstname|escape}" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.clientarealastname}</label>
                                <input type="text" class="form-control" name="lastname" value="{$clientsdetails.lastname|escape}" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.clientareaemail}</label>
                                <input type="email" class="form-control" name="email" value="{$clientsdetails.email|escape}" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.clientareacompanyname}</label>
                                <input type="text" class="form-control" name="companyname" value="{$clientsdetails.companyname|escape}">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.clientareaphonenumber}</label>
                                <input type="tel" class="form-control" name="phonenumber" value="{$clientsdetails.phonenumber|escape}">
                            </div>
                        </div>

                        <h6 class="fw-700 mb-3">{$LANG.billingaddress|default:'Billing Address'}</h6>
                        <div class="row g-3 mb-4">
                            <div class="col-12">
                                <label class="form-label">{$LANG.clientareaaddress1}</label>
                                <input type="text" class="form-control" name="address1" value="{$clientsdetails.address1|escape}" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label">{$LANG.clientareaaddress2}</label>
                                <input type="text" class="form-control" name="address2" value="{$clientsdetails.address2|escape}">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">{$LANG.clientareacity}</label>
                                <input type="text" class="form-control" name="city" value="{$clientsdetails.city|escape}" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">{$LANG.clientareastate}</label>
                                <input type="text" class="form-control" name="state" value="{$clientsdetails.state|escape}" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">{$LANG.clientareapostcode}</label>
                                <input type="text" class="form-control" name="postcode" value="{$clientsdetails.postcode|escape}" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.clientareacountry}</label>
                                <select name="country" class="form-select" required>
                                    {if $countries}
                                        {foreach from=$countries item=country_name key=country_code}
                                            <option value="{$country_code}" {if $clientsdetails.country eq $country_code}selected{/if}>{$country_name}</option>
                                        {/foreach}
                                    {else}
                                        <option value="{$clientsdetails.country}">{$clientsdetails.country}</option>
                                    {/if}
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">{$LANG.clientareataxid|default:'Tax ID'}</label>
                                <input type="text" class="form-control" name="tax_id" value="{$clientsdetails.tax_id|escape}">
                            </div>
                        </div>

                        {if $customfields}
                            <h6 class="fw-700 mb-3">{$LANG.additionalinformation|default:'Additional Information'}</h6>
                            <div class="row g-3 mb-4">
                                {foreach from=$customfields item=customfield}
                                    <div class="col-md-6">
                                        <label class="form-label">{$customfield.name}</label>
                                        {$customfield.input}
                                        {if $customfield.description}<div class="form-text">{$customfield.description}</div>{/if}
                                    </div>
                                {/foreach}
                            </div>
                        {/if}

                        <h6 class="fw-700 mb-3">{$LANG.communicationpreferences|default:'Communication Preferences'}</h6>
                        <div class="mb-4">
                            {if $emailpreferences}
                                {foreach from=$emailpreferences item=label key=name}
                                    <div class="form-check">
                                        <input type="checkbox" class="form-check-input" name="emailpreferences[{$name}]" id="emailpref_{$name}" value="1" {if $clientsdetails.$name}checked{/if}>
                                        <label class="form-check-label" for="emailpref_{$name}">{$label}</label>
                                    </div>
                                {/foreach}
                            {else}
                                <div class="form-check">
                                    <input type="checkbox" class="form-check-input" name="marketing_emails_opt_in" id="marketing" value="1" {if $clientsdetails.marketing_emails_opt_in}checked{/if}>
                                    <label class="form-check-label" for="marketing">{$LANG.clientareamarketingoptin|default:'Receive marketing emails'}</label>
                                </div>
                            {/if}
                        </div>

                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-check2 me-1"></i> {$LANG.clientareasavechanges|default:'Save Changes'}
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
