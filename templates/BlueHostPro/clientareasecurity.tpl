{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.accountsecurity|default:'Account Security'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.accountsecurity|default:'Security'}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            {if $successful}
                <div class="alert alert-success alert-auto-dismiss"><i class="bi bi-check2-circle me-1"></i> {$successmessage|default:'Saved successfully.'}</div>
            {/if}
            {if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

            <div class="row g-4">
                {* === Change Password === *}
                <div class="col-lg-6">
                    <div class="card h-100">
                        <div class="card-header">
                            <h6 class="card-title mb-0"><i class="bi bi-key text-primary me-1"></i> {$LANG.changepassword|default:'Change Password'}</h6>
                        </div>
                        <div class="card-body">
                            <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                                <input type="hidden" name="token" value="{$token}">
                                <input type="hidden" name="action" value="changepw">

                                <div class="mb-3">
                                    <label class="form-label">{$LANG.changepasswordcurrent|default:'Current Password'}</label>
                                    <input type="password" class="form-control" name="existingpw" required autocomplete="current-password">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">{$LANG.changepasswordnew|default:'New Password'}</label>
                                    <input type="password" class="form-control" name="newpw" required minlength="8" autocomplete="new-password">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">{$LANG.changepasswordconfirm|default:'Confirm New Password'}</label>
                                    <input type="password" class="form-control" name="confirmpw" required minlength="8" autocomplete="new-password">
                                </div>
                                <button type="submit" class="btn btn-primary">{$LANG.changepasswordsubmit|default:'Update Password'}</button>
                            </form>
                        </div>
                    </div>
                </div>

                {* === Two Factor Auth === *}
                <div class="col-lg-6">
                    <div class="card h-100">
                        <div class="card-header">
                            <h6 class="card-title mb-0"><i class="bi bi-shield-lock text-primary me-1"></i> {$LANG.twofactorauth|default:'Two-Factor Authentication'}</h6>
                        </div>
                        <div class="card-body">
                            <p class="text-muted small">
                                {$LANG.twofactorauthdesc|default:'Add an extra layer of security by requiring a verification code in addition to your password.'}
                            </p>

                            {if $twoFAEnabled}
                                <div class="alert alert-success">
                                    <i class="bi bi-check2-circle me-1"></i> {$LANG.twofactorenabled|default:'Two-factor authentication is enabled.'}
                                </div>
                                <a href="{$WEB_ROOT}/clientarea.php?action=security&disable2fa=true&token={$token}" class="btn btn-outline-danger">{$LANG.disable2fa|default:'Disable Two-Factor'}</a>
                            {else}
                                <div class="alert alert-warning">
                                    <i class="bi bi-exclamation-triangle me-1"></i> {$LANG.twofactordisabled|default:'Two-factor is not enabled on your account.'}
                                </div>
                                <a href="{$WEB_ROOT}/clientarea.php?action=security&enable2fa=true&token={$token}" class="btn btn-primary">{$LANG.enable2fa|default:'Enable Two-Factor'}</a>
                            {/if}
                        </div>
                    </div>
                </div>

                {* === Recent Activity === *}
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h6 class="card-title mb-0"><i class="bi bi-clock-history text-primary me-1"></i> {$LANG.recentactivity|default:'Recent Login Activity'}</h6>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table mb-0">
                                    <thead>
                                        <tr>
                                            <th>{$LANG.date}</th>
                                            <th>{$LANG.ipaddress|default:'IP Address'}</th>
                                            <th>{$LANG.useragent|default:'Browser / Device'}</th>
                                            <th>{$LANG.status}</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    {if $loginhistory && count($loginhistory) > 0}
                                        {foreach from=$loginhistory item=entry}
                                            <tr>
                                                <td>{$entry.created_at|default:$entry.date}</td>
                                                <td><code>{$entry.ip_address|default:$entry.ipaddr}</code></td>
                                                <td class="text-muted small">{$entry.user_agent|default:$entry.browser|truncate:60}</td>
                                                <td>
                                                    {if $entry.successful}
                                                        <span class="badge status-active">{$LANG.success|default:'Success'}</span>
                                                    {else}
                                                        <span class="badge status-suspended">{$LANG.failed|default:'Failed'}</span>
                                                    {/if}
                                                </td>
                                            </tr>
                                        {/foreach}
                                    {else}
                                        <tr><td colspan="4" class="text-center text-muted small py-4">{$LANG.norecentactivity|default:'No recent login activity'}</td></tr>
                                    {/if}
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                {* === Security Question === *}
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h6 class="card-title mb-0"><i class="bi bi-question-circle text-primary me-1"></i> {$LANG.securityquestion}</h6>
                        </div>
                        <div class="card-body">
                            <form method="post" action="{$smarty.server.PHP_SELF}">
                                <input type="hidden" name="token" value="{$token}">
                                <input type="hidden" name="action" value="securityquestion">
                                <div class="row g-3 align-items-end">
                                    <div class="col-md-5">
                                        <label class="form-label">{$LANG.securityquestion}</label>
                                        <select name="securityqid" class="form-select">
                                            {if $securityquestions}
                                                {foreach from=$securityquestions item=question}
                                                    <option value="{$question.id}" {if $clientsdetails.securityqid eq $question.id}selected{/if}>{$question.question}</option>
                                                {/foreach}
                                            {/if}
                                        </select>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">{$LANG.securityanswer}</label>
                                        <input type="text" class="form-control" name="securityqans">
                                    </div>
                                    <div class="col-md-3">
                                        <button type="submit" class="btn btn-primary w-100">{$LANG.clientareasavechanges|default:'Save'}</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
