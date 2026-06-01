{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.contactus}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item active">{$LANG.contactus}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-4">
                <h3 class="fw-800 mb-3">{$LANG.contactusget|default:'Get in touch'}</h3>
                <p class="text-muted">{$LANG.contactdesc|default:"We're here to help. Reach out via any of the channels below or use the form to send us a message."}</p>

                <div class="mt-4">
                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-headset"></i></div>
                        <div>
                            <h6 class="fw-700 mb-1">24/7 Support</h6>
                            <p class="small text-muted mb-0">support@bluehostpro.com<br><a href="{$WEB_ROOT}/submitticket.php" class="small">Submit Ticket</a></p>
                        </div>
                    </div>

                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-currency-dollar"></i></div>
                        <div>
                            <h6 class="fw-700 mb-1">Sales</h6>
                            <p class="small text-muted mb-0">sales@bluehostpro.com<br>+1 (800) 555-0199</p>
                        </div>
                    </div>

                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-geo-alt"></i></div>
                        <div>
                            <h6 class="fw-700 mb-1">Headquarters</h6>
                            <p class="small text-muted mb-0">555 Cloud Avenue<br>San Francisco, CA 94105<br>United States</p>
                        </div>
                    </div>

                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-clock"></i></div>
                        <div>
                            <h6 class="fw-700 mb-1">Response Time</h6>
                            <p class="small text-muted mb-0">Typically under 1 hour for tickets<br>Sales: 24 hours business days</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="card">
                    <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-envelope text-primary me-1"></i>{$LANG.contactsendmessage|default:'Send us a message'}</h5></div>
                    <div class="card-body">
                        {if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}
                        {if $success}
                            <div class="alert alert-success"><i class="bi bi-check2-circle me-1"></i>{$LANG.contactsuccess|default:"Thanks! We've received your message and will reply soon."}</div>
                        {/if}

                        <form method="post" action="{$smarty.server.PHP_SELF}" class="needs-validation" novalidate>
                            <input type="hidden" name="token" value="{$token}">
                            <input type="hidden" name="action" value="send">

                            <div class="row g-3">
                                <div class="col-md-6"><label class="form-label">{$LANG.clientareafirstname}</label><input type="text" name="name" class="form-control" required value="{$name|escape}"></div>
                                <div class="col-md-6"><label class="form-label">{$LANG.clientareaemail}</label><input type="email" name="email" class="form-control" required value="{$email|escape}"></div>
                                <div class="col-md-12"><label class="form-label">{$LANG.contactsubject|default:'Subject'}</label><input type="text" name="subject" class="form-control" required value="{$subject|escape}"></div>
                                <div class="col-md-12"><label class="form-label">{$LANG.contactmessage|default:'Message'}</label><textarea name="message" class="form-control" rows="6" required>{$message|escape}</textarea></div>
                                {if $captcha}<div class="col-12">{include file="$template/includes/captcha.tpl"}</div>{/if}
                                <div class="col-12">
                                    <button type="submit" class="btn btn-primary btn-lg"><i class="bi bi-send me-1"></i>{$LANG.contactsend|default:'Send Message'}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
