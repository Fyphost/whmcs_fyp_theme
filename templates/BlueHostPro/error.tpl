{include file="$template/header.tpl"}

<section class="section text-center">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7">
                <div class="feature-icon mx-auto" style="width:88px;height:88px;font-size:2.5rem;background:#FEE2E2;color:#991B1B;"><i class="bi bi-exclamation-triangle"></i></div>
                <h2 class="fw-800 mt-3">{$LANG.errortitle|default:'Something went wrong'}</h2>
                <p class="text-muted lead">{$errormessage|default:$LANG.errordescription|default:'An unexpected error occurred while processing your request.'}</p>
                <div class="d-flex justify-content-center gap-2 mt-4 flex-wrap">
                    <a href="{$WEB_ROOT}/" class="btn btn-primary"><i class="bi bi-house me-1"></i>{$LANG.gobackhome|default:'Go to Home'}</a>
                    <a href="javascript:history.back()" class="btn btn-outline-primary"><i class="bi bi-arrow-left me-1"></i>{$LANG.goback|default:'Go Back'}</a>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
