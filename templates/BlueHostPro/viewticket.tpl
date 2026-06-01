{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <h1 class="page-title">#{$tid} - {$subject|truncate:60}</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                        <li class="breadcrumb-item"><a href="{$WEB_ROOT}/supporttickets.php">{$LANG.clientareanavtickets}</a></li>
                        <li class="breadcrumb-item active">#{$tid}</li>
                    </ol>
                </nav>
            </div>
            <div class="d-flex gap-2">
                {if $status neq 'Closed'}
                <a href="{$smarty.server.PHP_SELF}?tid={$tid}&c={$c}&closeticket=1" class="btn btn-outline-danger" onclick="return confirm('Close this ticket?')"><i class="bi bi-x-circle me-1"></i>{$LANG.supportticketsclose|default:'Close Ticket'}</a>
                {/if}
                <a href="{$WEB_ROOT}/dl.php?type=t&id={$tid}" class="btn btn-outline-primary"><i class="bi bi-download me-1"></i>{$LANG.supportticketsprint|default:'Print'}</a>
            </div>
        </div>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            {if $errormessage}<div class="alert alert-danger"><ul class="mb-0">{$errormessage}</ul></div>{/if}
            {if $successmessage}<div class="alert alert-success alert-auto-dismiss">{$successmessage}</div>{/if}

            {* Ticket Details *}
            <div class="card mb-3">
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-md-3"><small class="text-muted text-uppercase fw-700">{$LANG.supportticketsdepartment}</small><div class="fw-700">{$department}</div></div>
                        <div class="col-md-3"><small class="text-muted text-uppercase fw-700">{$LANG.supportticketsstatus}</small><div><span class="badge status-{$status|lower|regex_replace:"/[^a-z]/":""}">{$status}</span></div></div>
                        <div class="col-md-3"><small class="text-muted text-uppercase fw-700">{$LANG.supportticketspriority}</small><div class="fw-700">{$urgency}</div></div>
                        <div class="col-md-3"><small class="text-muted text-uppercase fw-700">{$LANG.supportticketslastreply|default:'Last Update'}</small><div class="fw-700">{$lastreply}</div></div>
                    </div>
                </div>
            </div>

            {* Replies *}
            {foreach from=$replies item=reply}
                <div class="card mb-3 {if $reply.admin}border-primary{/if}">
                    <div class="card-body">
                        <div class="d-flex justify-content-between mb-2">
                            <div class="d-flex align-items-center gap-2">
                                <div class="testimonial-avatar">{$reply.name|truncate:1:""|upper}</div>
                                <div>
                                    <div class="fw-700">{$reply.name}{if $reply.admin} <span class="badge bg-primary text-white">{$LANG.staff|default:'Staff'}</span>{/if}</div>
                                    <small class="text-muted">{$reply.date}</small>
                                </div>
                            </div>
                        </div>
                        <div class="ticket-message">
                            {$reply.message|nl2br}
                        </div>
                        {if $reply.attachments}
                            <hr class="my-2">
                            <small class="text-muted fw-700">{$LANG.supportticketsattachments}:</small>
                            <div class="d-flex flex-wrap gap-2 mt-1">
                                {foreach from=$reply.attachments item=attachment}
                                    <a href="{$WEB_ROOT}/dl.php?type={if $reply.admin}r{else}c{/if}&id={$reply.attachments_removelink}{$attachment@index}" class="btn btn-sm btn-outline-primary"><i class="bi bi-paperclip me-1"></i>{$attachment}</a>
                                {/foreach}
                            </div>
                        {/if}
                    </div>
                </div>
            {/foreach}

            {* Reply Form *}
            {if $status neq 'Closed'}
                <div class="card">
                    <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-reply text-primary me-1"></i> {$LANG.supportticketsreply|default:'Reply'}</h5></div>
                    <div class="card-body">
                        <form method="post" action="{$smarty.server.PHP_SELF}?tid={$tid}&c={$c}" enctype="multipart/form-data" class="needs-validation" novalidate>
                            <input type="hidden" name="token" value="{$token}">
                            <input type="hidden" name="action" value="reply">

                            <div class="mb-3">
                                <textarea name="message" class="form-control" rows="6" required placeholder="{$LANG.supportticketsmessage}"></textarea>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">{$LANG.supportticketsattachments}</label>
                                <input type="file" name="attachments[]" class="form-control" multiple>
                            </div>

                            {if $captcha}<div class="mb-3">{include file="$template/includes/captcha.tpl"}</div>{/if}

                            <button type="submit" class="btn btn-primary"><i class="bi bi-send me-1"></i>{$LANG.supportticketsreplybutton|default:'Submit Reply'}</button>
                        </form>
                    </div>
                </div>
            {else}
                <div class="alert alert-secondary text-center">
                    <i class="bi bi-info-circle me-1"></i> {$LANG.supportticketclosed|default:'This ticket has been closed.'}
                    <br>
                    <a href="{$WEB_ROOT}/submitticket.php" class="btn btn-primary btn-sm mt-2">{$LANG.opennewticket}</a>
                </div>
            {/if}
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
