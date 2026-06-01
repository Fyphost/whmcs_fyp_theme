{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.domaintransfertitle|default:'Transfer Your Domain'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/domainchecker.php">{$LANG.navdomains|default:'Domains'}</a></li>
                <li class="breadcrumb-item active">{$LANG.domaintransfer|default:'Transfer'}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-6">
                <h3 class="fw-800 mb-3">{$LANG.domaintransferto|default:'Transfer your domain to us in 3 easy steps'}</h3>
                <ol class="list-unstyled">
                    <li class="mb-3"><i class="bi bi-1-circle-fill text-primary me-2"></i> Unlock your domain at your current registrar</li>
                    <li class="mb-3"><i class="bi bi-2-circle-fill text-primary me-2"></i> Get the EPP / Authorization code</li>
                    <li class="mb-3"><i class="bi bi-3-circle-fill text-primary me-2"></i> Submit the transfer here and we'll handle the rest</li>
                </ol>

                <div class="alert alert-info mt-4">
                    <i class="bi bi-info-circle me-1"></i> Most domain transfers complete within 5-7 days and include 1 year of free renewal.
                </div>
            </div>

            <div class="col-lg-6">
                <div class="card">
                    <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-arrow-left-right text-primary me-1"></i> {$LANG.domaintransfer|default:'Transfer Domain'}</h5></div>
                    <div class="card-body">
                        <form action="{$WEB_ROOT}/domainchecker.php" method="post" data-domain-search class="needs-validation" novalidate>
                            <input type="hidden" name="token" value="{$token}">
                            <input type="hidden" name="transfer" value="1">
                            <div class="mb-3">
                                <label class="form-label">{$LANG.domainentername|default:'Domain Name'}</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-globe"></i></span>
                                    <input type="text" name="domain" class="form-control" placeholder="example.com" required>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">{$LANG.domainepp|default:'EPP / Authorization Code'} <span class="text-muted">({$LANG.optional|default:'optional now'})</span></label>
                                <input type="text" name="epp" class="form-control" autocomplete="off">
                            </div>
                            <button type="submit" class="btn btn-primary w-100"><i class="bi bi-arrow-right me-1"></i> {$LANG.domaintransferbutton|default:'Transfer Domain'}</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
