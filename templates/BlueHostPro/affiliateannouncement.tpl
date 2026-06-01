{include file="$template/header.tpl"}

<div class="container py-5 text-center">
    <div class="feature-icon mx-auto mb-3" style="width:88px;height:88px;font-size:2.5rem;"><i class="bi bi-people"></i></div>
    <h2 class="fw-800">{$LANG.affiliateactivated|default:'Welcome to the Affiliate Program'}</h2>
    <p class="text-muted lead">{$LANG.affiliateactivatedmsg|default:'Your affiliate account has been activated successfully.'}</p>
    <a href="{$WEB_ROOT}/affiliates.php" class="btn btn-primary mt-3">{$LANG.affiliategotodash|default:'Go to Affiliate Dashboard'}</a>
</div>

{include file="$template/footer.tpl"}
