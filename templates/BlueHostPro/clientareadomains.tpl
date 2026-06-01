{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.clientareanavdomains|default:'My Domains'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.clientareanavdomains}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center flex-wrap gap-2">
                    <h5 class="card-title mb-0"><i class="bi bi-globe text-primary me-1"></i> {$LANG.clientareanavdomains}</h5>
                    <a href="{$WEB_ROOT}/domainchecker.php" class="btn btn-sm btn-primary"><i class="bi bi-plus me-1"></i>{$LANG.navregisterdomain|default:'Register Domain'}</a>
                </div>
                <div class="card-body p-0">
                    {if $domains && count($domains) > 0}
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>{$LANG.clientareadomain|default:'Domain'}</th>
                                        <th>{$LANG.clientareahostingregdate|default:'Registered'}</th>
                                        <th>{$LANG.domainnextduedate|default:'Next Due Date'}</th>
                                        <th>{$LANG.clientareahostingregperiod|default:'Period'}</th>
                                        <th>{$LANG.clientareastatus}</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                {foreach from=$domains item=domain}
                                    <tr>
                                        <td><strong>{$domain.domain}</strong></td>
                                        <td class="small">{$domain.regdate}</td>
                                        <td class="small">{$domain.nextduedate}</td>
                                        <td class="small">{$domain.regperiod} {$LANG.orderyears|default:'year(s)'}</td>
                                        <td><span class="badge status-{$domain.status|lower}">{$domain.status}</span></td>
                                        <td><a href="{$WEB_ROOT}/clientarea.php?action=domaindetails&id={$domain.id}" class="btn btn-sm btn-outline-primary">{$LANG.clientareanavmanage|default:'Manage'}</a></td>
                                    </tr>
                                {/foreach}
                                </tbody>
                            </table>
                        </div>
                    {else}
                        <div class="empty-state m-3">
                            <div class="empty-icon"><i class="bi bi-globe"></i></div>
                            <h5>{$LANG.clientareanodomains|default:'No domains registered'}</h5>
                            <p>{$LANG.clientareafirstdomain|default:'Find and register your perfect domain name.'}</p>
                            <a href="{$WEB_ROOT}/domainchecker.php" class="btn btn-primary">{$LANG.navregisterdomain|default:'Search Domains'}</a>
                        </div>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
