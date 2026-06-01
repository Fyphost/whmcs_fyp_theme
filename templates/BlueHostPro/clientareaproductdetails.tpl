{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$service->name|default:$service.product|default:'Service Details'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php?action=services">{$LANG.clientareanavservices}</a></li>
                <li class="breadcrumb-item active">{$LANG.clientareaproductdetails|default:'Details'}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            {if $successful}<div class="alert alert-success alert-auto-dismiss">{$successmessage|default:$LANG.changessavedsuccessfully}</div>{/if}
            {if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}

            <div class="row g-4">
                <div class="col-lg-8">
                    <div class="card mb-4">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="card-title mb-0">
                                <i class="bi bi-hdd-stack text-primary me-1"></i> {$service->name|default:$service.product}
                            </h5>
                            <span class="badge status-{$service->status|lower|default:$service.status|lower}">{$service->status|default:$service.status}</span>
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.clientareahostingdomain}</small>
                                    <div class="fw-700">{$service->domain|default:$service.domain|default:'-'}</div>
                                </div>
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.firstpaymentamount|default:'Amount'}</small>
                                    <div class="fw-700">{$service->firstPaymentAmount|default:$service.firstpaymentamount|default:'-'}</div>
                                </div>
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.orderbillingcycle}</small>
                                    <div class="fw-700">{$service->billingCycle|default:$service.billingcycle}</div>
                                </div>
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.clientareahostingnextduedate}</small>
                                    <div class="fw-700">{$service->nextDueDate|default:$service.nextduedate}</div>
                                </div>
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.clientareahostingregdate|default:'Registration Date'}</small>
                                    <div class="fw-700">{$service->registrationDate|default:$service.regdate}</div>
                                </div>
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.clientareahostingdedicatedip|default:'IP Address'}</small>
                                    <div class="fw-700">{$service->dedicatedIp|default:$service.dedicatedip|default:'-'}</div>
                                </div>
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.clientareahostingusername|default:'Username'}</small>
                                    <div class="fw-700"><code>{$service->username|default:$service.username|default:'-'}</code></div>
                                </div>
                                <div class="col-md-6">
                                    <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$LANG.clientareahostingserver|default:'Server'}</small>
                                    <div class="fw-700">{$service->serverHostname|default:$service.servername|default:'-'}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {* Module / Server Actions *}
                    {if $modulebuttons}
                    <div class="card mb-4">
                        <div class="card-header"><h6 class="card-title mb-0"><i class="bi bi-tools text-primary me-1"></i> {$LANG.clientareaserveractions|default:'Server Actions'}</h6></div>
                        <div class="card-body">
                            <div class="d-flex flex-wrap gap-2">
                                {foreach from=$modulebuttons key=label item=function}
                                    <a href="?action=productdetails&id={$serviceid|default:$service->id}&modop=custom&a={$function}" class="btn btn-outline-primary btn-sm">{$label}</a>
                                {/foreach}
                            </div>
                        </div>
                    </div>
                    {/if}

                    {* cPanel / Control Panel Login *}
                    {if $modulecustombuttons || $serverdetails}
                    <div class="card mb-4">
                        <div class="card-header"><h6 class="card-title mb-0"><i class="bi bi-box-arrow-up-right text-primary me-1"></i> {$LANG.serverhostname|default:'Quick Access'}</h6></div>
                        <div class="card-body">
                            {if $loginlink}
                                <a href="{$loginlink}" target="_blank" class="btn btn-primary"><i class="bi bi-box-arrow-up-right me-1"></i> {$LANG.cpanellogin|default:'Login to Control Panel'}</a>
                            {/if}
                            {if $serverdetails.hostname}
                                <a href="https://{$serverdetails.hostname}:2087" target="_blank" class="btn btn-outline-primary"><i class="bi bi-shield me-1"></i> WHM</a>
                                <a href="https://{$serverdetails.hostname}:2083" target="_blank" class="btn btn-outline-primary"><i class="bi bi-grid me-1"></i> cPanel</a>
                            {/if}
                        </div>
                    </div>
                    {/if}

                    {* Custom Fields *}
                    {if $customfields}
                    <div class="card mb-4">
                        <div class="card-header"><h6 class="card-title mb-0">{$LANG.additionalinformation|default:'Additional Information'}</h6></div>
                        <div class="card-body">
                            <div class="row g-3">
                                {foreach from=$customfields item=customfield}
                                    <div class="col-md-6">
                                        <small class="text-muted text-uppercase fw-700" style="letter-spacing:.05em;">{$customfield.name}</small>
                                        <div>{$customfield.value|default:$customfield.input}</div>
                                    </div>
                                {/foreach}
                            </div>
                        </div>
                    </div>
                    {/if}
                </div>

                <div class="col-lg-4">
                    {* Quick Actions *}
                    <div class="card mb-3">
                        <div class="card-header"><h6 class="card-title mb-0">{$LANG.clientareanavmanage|default:'Manage Service'}</h6></div>
                        <div class="list-group list-group-flush">
                            {if $upgradeavailable}
                                <a href="{$WEB_ROOT}/upgrade.php?type=package&id={$serviceid|default:$service->id}" class="list-group-item list-group-item-action"><i class="bi bi-arrow-up-circle text-primary me-1"></i> {$LANG.clientareahostingupgradeproduct|default:'Upgrade / Downgrade'}</a>
                            {/if}
                            {if $configurableoptions}
                                <a href="{$WEB_ROOT}/upgrade.php?type=configoptions&id={$serviceid|default:$service->id}" class="list-group-item list-group-item-action"><i class="bi bi-sliders text-primary me-1"></i> {$LANG.upgradeconfigoptions|default:'Configurable Options'}</a>
                            {/if}
                            {if $allowcancellation}
                                <a href="{$WEB_ROOT}/clientarea.php?action=cancel&id={$serviceid|default:$service->id}" class="list-group-item list-group-item-action text-danger"><i class="bi bi-x-circle me-1"></i> {$LANG.cancellationrequest|default:'Request Cancellation'}</a>
                            {/if}
                        </div>
                    </div>

                    {if $service->statsTotalUsage || $bwlimit}
                    <div class="card mb-3">
                        <div class="card-header"><h6 class="card-title mb-0">{$LANG.clientareahostingdiskusage|default:'Resource Usage'}</h6></div>
                        <div class="card-body">
                            {if $diskusage || $disklimit}
                            <div class="mb-3">
                                <div class="d-flex justify-content-between small mb-1">
                                    <span>{$LANG.clientareahostingdisk|default:'Disk Usage'}</span>
                                    <span class="fw-700">{$diskusage|default:0} / {$disklimit|default:'-'} MB</span>
                                </div>
                                <div class="progress" style="height:6px;border-radius:99px;">
                                    <div class="progress-bar" style="width:{if $disklimit > 0}{($diskusage / $disklimit) * 100}{else}0{/if}%;background:#2563EB;"></div>
                                </div>
                            </div>
                            {/if}
                            {if $bwusage || $bwlimit}
                            <div>
                                <div class="d-flex justify-content-between small mb-1">
                                    <span>{$LANG.clientareahostingbw|default:'Bandwidth'}</span>
                                    <span class="fw-700">{$bwusage|default:0} / {$bwlimit|default:'-'} MB</span>
                                </div>
                                <div class="progress" style="height:6px;border-radius:99px;">
                                    <div class="progress-bar" style="width:{if $bwlimit > 0}{($bwusage / $bwlimit) * 100}{else}0{/if}%;background:#2563EB;"></div>
                                </div>
                            </div>
                            {/if}
                        </div>
                    </div>
                    {/if}

                    {if $addons && count($addons) > 0}
                    <div class="card">
                        <div class="card-header"><h6 class="card-title mb-0">{$LANG.clientareaaddonsheading|default:'Active Add-ons'}</h6></div>
                        <ul class="list-group list-group-flush">
                            {foreach from=$addons item=addon}
                            <li class="list-group-item">
                                <div class="fw-700 small">{$addon.name}</div>
                                <small class="text-muted">{$addon.recurring} {$addon.billingcycle}</small>
                            </li>
                            {/foreach}
                        </ul>
                    </div>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
