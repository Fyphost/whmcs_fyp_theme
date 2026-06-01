{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.clientareanavemails|default:'Email History'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/clientarea.php">{$LANG.clientareanavhome}</a></li>
                <li class="breadcrumb-item active">{$LANG.clientareanavemails}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container">
    <div class="client-layout">
        {include file="$template/sidebar.tpl" sidebar=$primarySidebar}

        <div class="client-main">
            <div class="card">
                <div class="card-header">
                    <h5 class="card-title mb-0"><i class="bi bi-envelope text-primary me-1"></i> {$LANG.clientareanavemails}</h5>
                </div>
                <div class="card-body p-0">
                    {if $emails && count($emails) > 0}
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>{$LANG.date}</th>
                                        <th>{$LANG.emailsubject|default:'Subject'}</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                {foreach from=$emails item=email}
                                    <tr>
                                        <td class="small">{$email.date}</td>
                                        <td>{$email.subject}</td>
                                        <td class="text-end"><a href="{$WEB_ROOT}/viewemail.php?id={$email.id}" class="btn btn-sm btn-outline-primary">{$LANG.clientareaviewemail|default:'View'}</a></td>
                                    </tr>
                                {/foreach}
                                </tbody>
                            </table>
                        </div>
                    {else}
                        <div class="empty-state m-3">
                            <div class="empty-icon"><i class="bi bi-inbox"></i></div>
                            <h5>{$LANG.clientareanoemails|default:'No emails yet'}</h5>
                            <p>{$LANG.clientareaemailsempty|default:'Emails sent to your account will appear here.'}</p>
                        </div>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

{include file="$template/footer.tpl"}
