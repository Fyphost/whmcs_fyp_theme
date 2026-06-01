{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.networkstatustitle|default:'Network Status'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item active">{$LANG.networkstatustitle}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        {* Overall System Status *}
        <div class="card mb-4">
            <div class="card-body p-4 text-center">
                {if $currentissues && count($currentissues) > 0}
                    <div class="display-6 mb-2"><i class="bi bi-exclamation-triangle text-warning"></i></div>
                    <h3 class="fw-800 mb-2">{$LANG.networkstatusissues|default:'Service Issues Detected'}</h3>
                    <p class="text-muted">{$LANG.networkstatusissuesdesc|default:'We are working to resolve the following issues.'}</p>
                {else}
                    <div class="display-6 mb-2"><i class="bi bi-check2-circle text-success"></i></div>
                    <h3 class="fw-800 mb-2">{$LANG.networkstatusalloperational|default:'All Systems Operational'}</h3>
                    <p class="text-muted">{$LANG.networkstatusoperationaldesc|default:'All services are running smoothly.'}</p>
                {/if}
            </div>
        </div>

        {* Tabs *}
        <ul class="nav nav-tabs mb-3">
            <li class="nav-item"><a class="nav-link {if !$type || $type eq 'current'}active{/if}" href="{$smarty.server.PHP_SELF}">{$LANG.networkstatuscurrent|default:'Current Issues'}</a></li>
            <li class="nav-item"><a class="nav-link {if $type eq 'scheduled'}active{/if}" href="{$smarty.server.PHP_SELF}?type=scheduled">{$LANG.networkstatusscheduled|default:'Scheduled Maintenance'}</a></li>
            <li class="nav-item"><a class="nav-link {if $type eq 'past'}active{/if}" href="{$smarty.server.PHP_SELF}?type=past">{$LANG.networkstatuspast|default:'Past Issues'}</a></li>
        </ul>

        {* Issues List *}
        {if !$type || $type eq 'current'}
            {if $currentissues && count($currentissues) > 0}
                {foreach from=$currentissues item=issue}
                    <div class="card mb-3 border-warning">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start flex-wrap gap-2 mb-2">
                                <h5 class="fw-700 mb-0">{$issue.title}</h5>
                                <span class="badge badge-pending">{$issue.affecting}</span>
                            </div>
                            <small class="text-muted">{$LANG.networkstatusstart|default:'Started'}: {$issue.startdate}</small>
                            <hr>
                            <div>{$issue.description|nl2br}</div>
                        </div>
                    </div>
                {/foreach}
            {else}
                <div class="empty-state"><div class="empty-icon"><i class="bi bi-shield-check"></i></div><h5>{$LANG.networkstatusnocurrent|default:'No current issues'}</h5></div>
            {/if}
        {/if}

        {if $type eq 'scheduled'}
            {if $scheduledissues}
                {foreach from=$scheduledissues item=issue}
                    <div class="card mb-3">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <h5 class="fw-700 mb-0">{$issue.title}</h5>
                                <span class="badge badge-info">{$LANG.networkstatusscheduled|default:'Scheduled'}</span>
                            </div>
                            <small class="text-muted"><i class="bi bi-calendar"></i> {$issue.startdate} → {$issue.enddate}</small>
                            <hr>
                            <div>{$issue.description|nl2br}</div>
                        </div>
                    </div>
                {/foreach}
            {else}
                <div class="empty-state"><div class="empty-icon"><i class="bi bi-calendar-check"></i></div><h5>{$LANG.networkstatusnoscheduled|default:'No scheduled maintenance'}</h5></div>
            {/if}
        {/if}

        {if $type eq 'past'}
            {if $pastissues}
                {foreach from=$pastissues item=issue}
                    <div class="card mb-3">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <h5 class="fw-700 mb-0">{$issue.title}</h5>
                                <span class="badge status-active">{$LANG.networkstatusresolved|default:'Resolved'}</span>
                            </div>
                            <small class="text-muted">{$issue.startdate} - {$issue.enddate|default:'-'}</small>
                            <hr>
                            <div>{$issue.description|nl2br}</div>
                        </div>
                    </div>
                {/foreach}
            {else}
                <div class="empty-state"><div class="empty-icon"><i class="bi bi-clock-history"></i></div><h5>{$LANG.networkstatusnopast|default:'No past issues'}</h5></div>
            {/if}
        {/if}
    </div>
</section>

{include file="$template/footer.tpl"}
