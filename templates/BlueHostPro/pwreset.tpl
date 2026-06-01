{include file="$template/header.tpl"}

<section class="auth-wrapper">
    <div class="container">
        <div class="auth-card">
            <div class="text-center mb-4">
                <a href="{$WEB_ROOT}/">
                    <img src="{$WEB_ROOT}/templates/{$template}/assets/images/logo.svg" alt="{$companyname}" height="40">
                </a>
            </div>

            <h2>{$LANG.pwresetenternew|default:'Set a new password'}</h2>
            <p class="lead">{$LANG.pwresetenternewdesc|default:'Choose a strong password you have not used before.'}</p>

            {if $errormessage}
                <div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>
            {/if}

            {if $success}
                <div class="alert alert-success">
                    <i class="bi bi-check2-circle me-1"></i> {$LANG.pwresetvalidationsuccess}
                </div>
                <a href="{$WEB_ROOT}/login.php" class="btn btn-primary w-100">{$LANG.pwresetbacktologin|default:'Sign in'}</a>
            {else}
                <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                    <input type="hidden" name="token" value="{$token}">
                    <input type="hidden" name="action" value="finalize">
                    <input type="hidden" name="key" value="{$key|escape}">

                    <div class="mb-3">
                        <label class="form-label" for="newpw">{$LANG.clientareanewpassword|default:'New Password'}</label>
                        <div class="input-group">
                            <input type="password" class="form-control" name="newpw" id="newpw" required minlength="8" autocomplete="new-password">
                            <button type="button" class="btn btn-outline-secondary" data-toggle-password="#newpw" tabindex="-1"><i class="bi bi-eye"></i></button>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label" for="confirmpw">{$LANG.clientareaconfirmpassword}</label>
                        <input type="password" class="form-control" name="confirmpw" id="confirmpw" required minlength="8" autocomplete="new-password">
                    </div>

                    <button type="submit" class="btn btn-primary w-100 btn-lg">{$LANG.pwresetsubmit|default:'Reset Password'}</button>
                </form>
            {/if}
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
