{*
 * Captcha include - renders WHMCS captcha into a styled wrapper.
 *}
{if $captcha}
<div class="captcha-wrapper bg-soft border rounded-3 p-3 d-flex flex-wrap gap-3 align-items-center">
    {if $captcha.type eq 'recaptcha' || $captcha.type eq 'invisible'}
        <div class="g-recaptcha" data-sitekey="{$captcha.sitekey}"{if $captcha.type eq 'invisible'} data-size="invisible"{/if}></div>
        <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    {else}
        <div>
            <img src="{$captcha.image|default:'includes/verifyimage.php'}" alt="Captcha" style="border-radius:6px;">
        </div>
        <div class="flex-grow-1">
            <label class="form-label small fw-700">{$LANG.captchaverify|default:'Enter the characters above'}</label>
            <input type="text" name="code" class="form-control form-control-sm" autocomplete="off" required>
        </div>
    {/if}
</div>
{/if}
