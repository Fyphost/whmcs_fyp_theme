{include file="$template/header.tpl"}

<section class="auth-wrapper">
    <div class="container">
        <div class="auth-card">
            <div class="text-center mb-4">
                <a href="{$WEB_ROOT}/">
                    <img src="{$WEB_ROOT}/templates/{$template}/assets/images/logo.svg" alt="{$companyname}" height="40">
                </a>
            </div>

            <h2>{$LANG.pwresettitle}</h2>
            <p class="lead">{$LANG.pwresetdesc|default:"We'll email you a secure link to reset your password."}</p>

            {if $errormessage}
                <div class="alert alert-danger">
                    <i class="bi bi-exclamation-triangle-fill me-1"></i>
                    <ul class="mb-0">{$errormessage}</ul>
                </div>
            {/if}

            {if $success}
                <div class="alert alert-success">
                    <i class="bi bi-check2-circle me-1"></i> {$LANG.pwresetemailsent}
                </div>
                <a href="{$WEB_ROOT}/login.php" class="btn btn-primary w-100">
                    <i class="bi bi-arrow-left me-1"></i> {$LANG.pwresetbacktologin|default:'Back to Login'}
                </a>
            {else}
                <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                    <input type="hidden" name="token" value="{$token}">
                    <input type="hidden" name="action" value="reset">

                    <div class="mb-3">
                        <label class="form-label" for="email">{$LANG.clientareaemail}</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                            <input type="email" class="form-control" name="email" id="email" required autofocus value="{$smarty.post.email|escape}">
                        </div>
                    </div>

                    {if $captcha}
                    <div class="mb-3">{include file="$template/includes/captcha.tpl"}</div>
                    {/if}

                    <button type="submit" class="btn btn-primary w-100 btn-lg mb-3">
                        {$LANG.pwresetsubmit|default:'Send Reset Link'}
                    </button>

                    <div class="text-center text-muted small">
                        <a href="{$WEB_ROOT}/login.php"><i class="bi bi-arrow-left me-1"></i> {$LANG.pwresetbacktologin|default:'Back to Login'}</a>
                    </div>
                </form>
            {/if}
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
