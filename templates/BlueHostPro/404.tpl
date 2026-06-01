{include file="$template/header.tpl"}

<section class="section text-center">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7">
                <div class="display-1 fw-800 text-primary-bhp" style="font-size: clamp(5rem, 14vw, 9rem); line-height: 1;">404</div>
                <h2 class="fw-800 mt-3">{$LANG.errortitle|default:'Page Not Found'}</h2>
                <p class="text-muted lead">{$LANG.error404description|default:"The page you are looking for doesn't exist or has been moved."}</p>
                <div class="d-flex justify-content-center gap-2 mt-4 flex-wrap">
                    <a href="{$WEB_ROOT}/" class="btn btn-primary"><i class="bi bi-house me-1"></i>{$LANG.gobackhome|default:'Go to Home'}</a>
                    <a href="{$WEB_ROOT}/contact.php" class="btn btn-outline-primary"><i class="bi bi-envelope me-1"></i>{$LANG.contactus}</a>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
