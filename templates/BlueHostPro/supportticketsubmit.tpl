{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.opennewticket}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/supporttickets.php">{$LANG.clientareanavtickets}</a></li>
                <li class="breadcrumb-item active">{$LANG.opennewticket}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            {if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

            {if $step eq 'choosedepartment' || !$step}
                {* Step 1: Choose Department *}
                <div class="card">
                    <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-life-preserver text-primary me-1"></i> {$LANG.supportticketsubmit|default:'Choose a Department'}</h5></div>
                    <div class="card-body">
                        <p class="text-muted">{$LANG.supportticketsubmitdesc|default:'Select the department that best matches your inquiry.'}</p>

                        <div class="row g-3">
                            {if $departments}
                                {foreach from=$departments item=department}
                                    <div class="col-md-6">
                                        <a href="{$smarty.server.PHP_SELF}?step=2&deptid={$department.id}" class="text-decoration-none">
                                            <div class="feature-card h-100">
                                                <div class="feature-icon"><i class="bi bi-{$department.icon|default:'chat-dots'}"></i></div>
                                                <h6 class="fw-700">{$department.name}</h6>
                                                <p class="small text-muted mb-0">{$department.description|truncate:100}</p>
                                            </div>
                                        </a>
                                    </div>
                                {/foreach}
                            {/if}
                        </div>
                    </div>
                </div>
            {else}
                {* Step 2: Submit Form *}
                <div class="card">
                    <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-life-preserver text-primary me-1"></i> {$LANG.opennewticket}</h5></div>
                    <div class="card-body">
                        <form method="post" action="{$smarty.server.PHP_SELF}" enctype="multipart/form-data" class="needs-validation" novalidate>
                            <input type="hidden" name="token" value="{$token}">
                            <input type="hidden" name="step" value="3">

                            {if !$loggedin}
                            <div class="row g-3 mb-3">
                                <div class="col-md-6"><label class="form-label">{$LANG.clientareafirstname}</label><input type="text" name="name" class="form-control" required value="{$name|escape}"></div>
                                <div class="col-md-6"><label class="form-label">{$LANG.clientareaemail}</label><input type="email" name="email" class="form-control" required value="{$email|escape}"></div>
                            </div>
                            {/if}

                            <div class="row g-3 mb-3">
                                <div class="col-md-6">
                                    <label class="form-label">{$LANG.supportticketsdepartment}</label>
                                    <select name="deptid" class="form-select" required>
                                        {foreach from=$departments item=department}
                                            <option value="{$department.id}" {if $deptid eq $department.id}selected{/if}>{$department.name}</option>
                                        {/foreach}
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">{$LANG.supportticketspriority}</label>
                                    <select name="urgency" class="form-select" required>
                                        <option value="High">{$LANG.supportticketsticketurgencyhigh|default:'High'}</option>
                                        <option value="Medium" selected>{$LANG.supportticketsticketurgencymedium|default:'Medium'}</option>
                                        <option value="Low">{$LANG.supportticketsticketurgencylow|default:'Low'}</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">{$LANG.supportticketssubject}</label>
                                <input type="text" name="subject" class="form-control" required value="{$subject|escape}">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">{$LANG.supportticketsmessage|default:'Message'}</label>
                                <textarea name="message" class="form-control" rows="8" required>{$message|escape}</textarea>
                                <div class="form-text">{$LANG.supportticketssubmitmsgdesc|default:'Provide as much detail as possible to help us assist you faster.'}</div>
                            </div>

                            {if $relatedservices}
                            <div class="mb-3">
                                <label class="form-label">{$LANG.supportticketsrelatedservice|default:'Related Service'}</label>
                                <select name="relatedservice" class="form-select">
                                    <option value="">{$LANG.supportticketsnone|default:'-- None --'}</option>
                                    {foreach from=$relatedservices item=service key=key}
                                        <option value="{$key}">{$service}</option>
                                    {/foreach}
                                </select>
                            </div>
                            {/if}

                            {if $customfields}
                                {foreach from=$customfields item=customfield}
                                    <div class="mb-3">
                                        <label class="form-label">{$customfield.name}</label>
                                        {$customfield.input}
                                    </div>
                                {/foreach}
                            {/if}

                            <div class="mb-3">
                                <label class="form-label">{$LANG.supportticketsattachments}</label>
                                <input type="file" name="attachments[]" class="form-control" multiple>
                                <div class="form-text">{$LANG.supportticketsattachmentsallowed}</div>
                            </div>

                            {if $captcha}<div class="mb-3">{include file="$template/includes/captcha.tpl"}</div>{/if}

                            <button type="submit" class="btn btn-primary"><i class="bi bi-send me-1"></i>{$LANG.supportticketssubmitticket|default:'Submit Ticket'}</button>
                        </form>
                    </div>
                </div>
            {/if}
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
