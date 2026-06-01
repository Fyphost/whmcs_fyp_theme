{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.ticketfeedback|default:'Ticket Feedback'}</h1>
    </div>
</div>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-lg-7">
            <div class="card">
                <div class="card-body p-4">
                    {if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

                    {if $success}
                        <div class="text-center py-4">
                            <div class="order-complete-icon" style="width:64px;height:64px;font-size:1.75rem;"><i class="bi bi-check2"></i></div>
                            <h4 class="mt-3 fw-800">{$LANG.ticketfeedbackthankyou|default:'Thank you for your feedback'}</h4>
                            <p class="text-muted">{$LANG.ticketfeedbacksubmittedmsg|default:'Your feedback helps us improve our service.'}</p>
                            <a href="{$WEB_ROOT}/clientarea.php" class="btn btn-primary mt-2">{$LANG.clientareanavhome|default:'Back to Dashboard'}</a>
                        </div>
                    {else}
                        <h5 class="fw-700 mb-3"><i class="bi bi-star text-primary me-1"></i>{$LANG.ticketfeedbacktitle|default:'Rate Your Experience'}</h5>
                        <p class="text-muted">Ticket #{$tid} - {$subject|escape}</p>

                        <form method="post" action="{$smarty.server.PHP_SELF}?tid={$tid}&c={$c}" class="needs-validation" novalidate>
                            <input type="hidden" name="token" value="{$token}">
                            <input type="hidden" name="action" value="submit">

                            <div class="mb-3">
                                <label class="form-label">{$LANG.ticketfeedbackrating|default:'Rating'}</label>
                                <div class="d-flex gap-2">
                                    {section name=star start=1 loop=6}
                                        <label>
                                            <input type="radio" name="rating" value="{$smarty.section.star.index}" required class="d-none">
                                            <i class="bi bi-star fs-3 text-warning"></i>
                                        </label>
                                    {/section}
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">{$LANG.ticketfeedbackcomments|default:'Comments'}</label>
                                <textarea name="comments" class="form-control" rows="5"></textarea>
                            </div>

                            <button type="submit" class="btn btn-primary"><i class="bi bi-send me-1"></i>{$LANG.ticketfeedbacksubmit|default:'Submit Feedback'}</button>
                        </form>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
