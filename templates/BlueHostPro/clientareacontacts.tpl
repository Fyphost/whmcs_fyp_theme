{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.contacts|default:'Contacts & Sub-Accounts'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.contacts|default:'Contacts'}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            {if $successful}<div class="alert alert-success alert-auto-dismiss">{$successmessage|default:$LANG.changessavedsuccessfully}</div>{/if}
            {if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

            <div class="card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="card-title mb-0"><i class="bi bi-people text-primary me-1"></i> {$LANG.contactchooseselection|default:'Manage Contacts'}</h5>
                    <a href="{$smarty.server.PHP_SELF}?action=contacts&new=1" class="btn btn-sm btn-primary"><i class="bi bi-plus me-1"></i>{$LANG.addnewcontact|default:'Add Contact'}</a>
                </div>
                <div class="card-body">
                    <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                        <input type="hidden" name="token" value="{$token}">
                        <input type="hidden" name="sub" value="save">
                        <input type="hidden" name="contactid" value="{$contactid}">

                        <div class="mb-3">
                            <label class="form-label">{$LANG.contactchooseselection|default:'Select Contact'}</label>
                            <select name="contactid" class="form-select" onchange="this.form.submit()">
                                <option value="">{$LANG.contactaddnew|default:'Add New Contact...'}</option>
                                {if $contacts}
                                    {foreach from=$contacts item=contact}
                                        <option value="{$contact.id}" {if $contactid eq $contact.id}selected{/if}>{$contact.firstname} {$contact.lastname}{if $contact.companyname} - {$contact.companyname}{/if}</option>
                                    {/foreach}
                                {/if}
                            </select>
                        </div>

                        <hr class="my-4">

                        <h6 class="fw-700 mb-3">{$LANG.personalinformation|default:'Contact Information'}</h6>
                        <div class="row g-3">
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareafirstname}</label><input type="text" class="form-control" name="firstname" value="{$firstname|escape}" required></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientarealastname}</label><input type="text" class="form-control" name="lastname" value="{$lastname|escape}" required></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareaemail}</label><input type="email" class="form-control" name="email" value="{$email|escape}" required></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareacompanyname}</label><input type="text" class="form-control" name="companyname" value="{$companyname|escape}"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareaphonenumber}</label><input type="tel" class="form-control" name="phonenumber" value="{$phonenumber|escape}"></div>
                            <div class="col-12"><label class="form-label">{$LANG.clientareaaddress1}</label><input type="text" class="form-control" name="address1" value="{$address1|escape}"></div>
                            <div class="col-md-4"><label class="form-label">{$LANG.clientareacity}</label><input type="text" class="form-control" name="city" value="{$city|escape}"></div>
                            <div class="col-md-4"><label class="form-label">{$LANG.clientareastate}</label><input type="text" class="form-control" name="state" value="{$state|escape}"></div>
                            <div class="col-md-4"><label class="form-label">{$LANG.clientareapostcode}</label><input type="text" class="form-control" name="postcode" value="{$postcode|escape}"></div>
                            <div class="col-md-6"><label class="form-label">{$LANG.clientareacountry}</label>
                                <select name="country" class="form-select">
                                    {if $countries}{foreach from=$countries item=name key=code}<option value="{$code}" {if $country eq $code}selected{/if}>{$name}</option>{/foreach}{/if}
                                </select>
                            </div>
                        </div>

                        <hr class="my-4">

                        <h6 class="fw-700 mb-3">{$LANG.subaccountpermissions|default:'Sub-Account Permissions'}</h6>
                        <div class="form-check mb-3">
                            <input type="checkbox" class="form-check-input" id="subaccount" name="subaccount" value="1" {if $subaccount}checked{/if}>
                            <label class="form-check-label" for="subaccount">{$LANG.subaccountactivate|default:'Activate sub-account login'}</label>
                        </div>

                        <div class="row g-2 small">
                            <div class="col-md-6"><div class="form-check"><input type="checkbox" class="form-check-input" id="perm_profile" name="permissions[]" value="profile" {if "profile"|in_array:$permissions}checked{/if}><label class="form-check-label" for="perm_profile">Modify Master Account Profile</label></div></div>
                            <div class="col-md-6"><div class="form-check"><input type="checkbox" class="form-check-input" id="perm_contacts" name="permissions[]" value="contacts" {if "contacts"|in_array:$permissions}checked{/if}><label class="form-check-label" for="perm_contacts">View &amp; Manage Contacts</label></div></div>
                            <div class="col-md-6"><div class="form-check"><input type="checkbox" class="form-check-input" id="perm_products" name="permissions[]" value="products" {if "products"|in_array:$permissions}checked{/if}><label class="form-check-label" for="perm_products">View Products / Services</label></div></div>
                            <div class="col-md-6"><div class="form-check"><input type="checkbox" class="form-check-input" id="perm_invoices" name="permissions[]" value="invoices" {if "invoices"|in_array:$permissions}checked{/if}><label class="form-check-label" for="perm_invoices">View &amp; Pay Invoices</label></div></div>
                            <div class="col-md-6"><div class="form-check"><input type="checkbox" class="form-check-input" id="perm_tickets" name="permissions[]" value="tickets" {if "tickets"|in_array:$permissions}checked{/if}><label class="form-check-label" for="perm_tickets">View &amp; Open Support Tickets</label></div></div>
                            <div class="col-md-6"><div class="form-check"><input type="checkbox" class="form-check-input" id="perm_orders" name="permissions[]" value="orders" {if "orders"|in_array:$permissions}checked{/if}><label class="form-check-label" for="perm_orders">Place New Orders</label></div></div>
                        </div>

                        <hr class="my-4">

                        <button type="submit" class="btn btn-primary"><i class="bi bi-check2 me-1"></i>{$LANG.clientareasavechanges}</button>
                        {if $contactid}<button type="submit" name="delete" value="true" class="btn btn-outline-danger" onclick="return confirm('Delete this contact?')"><i class="bi bi-trash me-1"></i>{$LANG.clientareadelete|default:'Delete Contact'}</button>{/if}
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
