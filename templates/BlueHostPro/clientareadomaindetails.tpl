{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$domain.domain|default:'Domain Details'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php?action=domains">{$LANG.clientareanavdomains}</a></li>
                <li class="breadcrumb-item active">{$LANG.clientareanavmanage|default:'Manage'}</li>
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

            <ul class="nav nav-tabs mb-3" role="tablist">
                <li class="nav-item"><a class="nav-link active" data-bs-toggle="tab" href="#tab-overview"><i class="bi bi-info-circle me-1"></i>{$LANG.clientareaoverview|default:'Overview'}</a></li>
                <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#tab-nameservers"><i class="bi bi-hdd-network me-1"></i>{$LANG.clientareanameservers|default:'Nameservers'}</a></li>
                <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#tab-contacts"><i class="bi bi-person-rolodex me-1"></i>{$LANG.contacts|default:'Contacts'}</a></li>
                <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#tab-lock"><i class="bi bi-lock me-1"></i>{$LANG.domainregistrarlock|default:'Registrar Lock'}</a></li>
            </ul>

            <div class="tab-content">
                <div class="tab-pane fade show active" id="tab-overview">
                    <div class="card">
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-md-6"><small class="text-muted text-uppercase fw-700">Domain</small><div class="fw-700">{$domain.domain}</div></div>
                                <div class="col-md-6"><small class="text-muted text-uppercase fw-700">{$LANG.clientareastatus}</small><div><span class="badge status-{$domain.status|lower}">{$domain.status}</span></div></div>
                                <div class="col-md-6"><small class="text-muted text-uppercase fw-700">{$LANG.clientareahostingregdate}</small><div>{$domain.regdate}</div></div>
                                <div class="col-md-6"><small class="text-muted text-uppercase fw-700">{$LANG.domainnextduedate}</small><div>{$domain.nextduedate}</div></div>
                                <div class="col-md-6"><small class="text-muted text-uppercase fw-700">{$LANG.clientareahostingregperiod}</small><div>{$domain.regperiod} {$LANG.orderyears|default:'year(s)'}</div></div>
                                <div class="col-md-6"><small class="text-muted text-uppercase fw-700">{$LANG.firstpaymentamount|default:'Price'}</small><div class="fw-700">{$domain.firstpaymentamount|default:$domain.recurringamount}</div></div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="tab-nameservers">
                    <div class="card">
                        <div class="card-body">
                            <form method="post" action="{$smarty.server.PHP_SELF}">
                                <input type="hidden" name="token" value="{$token}">
                                <input type="hidden" name="sub" value="savens">
                                <p class="text-muted small">{$LANG.domainnsdesc|default:'Specify the nameservers used by this domain.'}</p>
                                {section name=ns start=1 loop=6}
                                    <div class="mb-2">
                                        <label class="form-label small">{$LANG.domainnameserver|default:'Nameserver'} {$smarty.section.ns.index}</label>
                                        <input type="text" class="form-control" name="ns{$smarty.section.ns.index}" value="{$ns[$smarty.section.ns.index]|escape}">
                                    </div>
                                {/section}
                                <button type="submit" class="btn btn-primary mt-2">{$LANG.clientareasavechanges|default:'Save Changes'}</button>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="tab-contacts">
                    <div class="card"><div class="card-body">
                        <p class="text-muted">{$LANG.contactsedit|default:'Update WHOIS contact details for this domain.'}</p>
                        <a href="{$smarty.server.PHP_SELF}?action=domaincontacts&id={$domain.id}" class="btn btn-primary">{$LANG.contactsedit|default:'Edit Contacts'}</a>
                    </div></div>
                </div>

                <div class="tab-pane fade" id="tab-lock">
                    <div class="card"><div class="card-body">
                        <form method="post" action="{$smarty.server.PHP_SELF}">
                            <input type="hidden" name="token" value="{$token}">
                            <input type="hidden" name="sub" value="lock">
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" id="reglock" name="reglock" value="1" {if $domain.reglock}checked{/if}>
                                <label class="form-check-label" for="reglock">{$LANG.domainregistrarlock}</label>
                            </div>
                            <p class="text-muted small mt-2">{$LANG.domainlockdesc|default:'Prevents unauthorized transfer of your domain.'}</p>
                            <button type="submit" class="btn btn-primary mt-2">{$LANG.clientareasavechanges|default:'Save Changes'}</button>
                        </form>
                    </div></div>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
