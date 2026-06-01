{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <h1 class="page-title">{$LANG.clientareanavtickets|default:'Support Tickets'}</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                        <li class="breadcrumb-item active">{$LANG.clientareanavtickets}</li>
                    </ol>
                </nav>
            </div>
            <a href="{$WEB_ROOT}/submitticket.php" class="btn btn-primary"><i class="bi bi-plus-circle me-1"></i>{$LANG.opennewticket}</a>
        </div>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            <div class="card">
                <div class="card-header">
                    <ul class="nav nav-tabs card-header-tabs">
                        <li class="nav-item"><a class="nav-link {if !$status || $status eq 'all'}active{/if}" href="{$smarty.server.PHP_SELF}">{$LANG.tickets|default:'All'}</a></li>
                        <li class="nav-item"><a class="nav-link {if $status eq 'Open'}active{/if}" href="{$smarty.server.PHP_SELF}?status=Open">{$LANG.supportticketsstatusopen|default:'Open'}</a></li>
                        <li class="nav-item"><a class="nav-link {if $status eq 'Answered'}active{/if}" href="{$smarty.server.PHP_SELF}?status=Answered">{$LANG.supportticketsstatusanswered|default:'Answered'}</a></li>
                        <li class="nav-item"><a class="nav-link {if $status eq 'Customer-Reply'}active{/if}" href="{$smarty.server.PHP_SELF}?status=Customer-Reply">{$LANG.supportticketsstatuscustomerreply|default:'Customer Reply'}</a></li>
                        <li class="nav-item"><a class="nav-link {if $status eq 'Closed'}active{/if}" href="{$smarty.server.PHP_SELF}?status=Closed">{$LANG.supportticketsstatusclosed|default:'Closed'}</a></li>
                    </ul>
                </div>
                <div class="card-body p-0">
                    {if $tickets && count($tickets) > 0}
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>{$LANG.supportticketssubject|default:'Subject'}</th>
                                        <th>{$LANG.supportticketsdepartment|default:'Department'}</th>
                                        <th>{$LANG.supportticketsstatus|default:'Status'}</th>
                                        <th>{$LANG.supportticketspriority|default:'Priority'}</th>
                                        <th>{$LANG.supportticketslastreply|default:'Last Reply'}</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                {foreach from=$tickets item=ticket}
                                    <tr>
                                        <td>
                                            <a href="{$WEB_ROOT}/viewticket.php?tid={$ticket.tid}&c={$ticket.c}" class="text-decoration-none">
                                                <strong>{$ticket.subject|truncate:60}</strong>
                                            </a>
                                            <div class="text-muted small">#{$ticket.tid}</div>
                                        </td>
                                        <td class="small">{$ticket.department}</td>
                                        <td><span class="badge status-{$ticket.status|lower|regex_replace:"/[^a-z]/":""}">{$ticket.status}</span></td>
                                        <td>
                                            {if $ticket.urgency eq 'High'}<span class="badge badge-overdue">{$ticket.urgency}</span>
                                            {elseif $ticket.urgency eq 'Medium'}<span class="badge badge-pending">{$ticket.urgency}</span>
                                            {else}<span class="badge badge-info">{$ticket.urgency}</span>{/if}
                                        </td>
                                        <td class="small">{$ticket.lastreply}</td>
                                        <td><a href="{$WEB_ROOT}/viewticket.php?tid={$ticket.tid}&c={$ticket.c}" class="btn btn-sm btn-outline-primary">{$LANG.viewticket|default:'View'}</a></td>
                                    </tr>
                                {/foreach}
                                </tbody>
                            </table>
                        </div>
                    {else}
                        <div class="empty-state m-3">
                            <div class="empty-icon"><i class="bi bi-life-preserver"></i></div>
                            <h5>{$LANG.noticketsfound|default:'No tickets yet'}</h5>
                            <p>{$LANG.opennewticketdesc|default:'Need help? Open a support ticket and our team will respond.'}</p>
                            <a href="{$WEB_ROOT}/submitticket.php" class="btn btn-primary">{$LANG.opennewticket}</a>
                        </div>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
