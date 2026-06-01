{include file="$template/header.tpl"}

<section class="auth-wrapper">
    <div class="container">
        <div class="auth-card">
            <div class="text-center mb-4">
                <a href="{$WEB_ROOT}/">
                    <img src="{$WEB_ROOT}/templates/{$template}/assets/images/logo.svg" alt="{$companyname}" height="40">
                </a>
            </div>

            <h2>{$LANG.clientareatitle}</h2>
            <p class="lead">{$LANG.signinincorrect|default:'Sign in to access your account'}</p>

            {if $incorrect}
                <div class="alert alert-danger">
                    <i class="bi bi-exclamation-triangle-fill me-1"></i> {$LANG.loginincorrect}
                </div>
            {/if}

            {if $errormessage}
                <div class="alert alert-danger">{$errormessage}</div>
            {/if}

            <form method="post" action="{routePath('login-validate')}" class="needs-validation" novalidate>
                <input type="hidden" name="token" value="{$token}">

                <div class="mb-3">
                    <label class="form-label" for="inputEmail">{$LANG.loginemail}</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                        <input type="email" class="form-control" name="username" id="inputEmail" autocomplete="email" autofocus required placeholder="you@example.com" value="{$smarty.post.username|escape}">
                    </div>
                </div>

                <div class="mb-3">
                    <div class="d-flex justify-content-between">
                        <label class="form-label" for="inputPassword">{$LANG.loginpassword}</label>
                        <a href="{$WEB_ROOT}/pwreset.php" class="text-sm">{$LANG.loginforgotten}</a>
                    </div>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-lock"></i></span>
                        <input type="password" class="form-control" name="password" id="inputPassword" autocomplete="current-password" required>
                        <button type="button" class="btn btn-outline-secondary" data-toggle-password="#inputPassword" tabindex="-1" aria-label="Toggle password"><i class="bi bi-eye"></i></button>
                    </div>
                </div>

                <div class="form-check mb-3">
                    <input class="form-check-input" type="checkbox" name="rememberme" id="rememberme">
                    <label class="form-check-label" for="rememberme">{$LANG.loginrememberme}</label>
                </div>

                <button type="submit" class="btn btn-primary w-100 btn-lg mb-3">
                    {$LANG.loginbutton} <i class="bi bi-arrow-right ms-1"></i>
                </button>

                {if $linkedAccountProviders}
                    <div class="text-center text-muted small mb-2">{$LANG.signinwith}</div>
                    <div class="d-flex gap-2 justify-content-center mb-3">
                        {$linkedAccountProviders}
                    </div>
                {/if}

                <div class="text-center text-muted small">
                    {$LANG.dontHaveAccount|default:"Don't have an account?"} <a href="{$WEB_ROOT}/register.php">{$LANG.register}</a>
                </div>
            </form>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
