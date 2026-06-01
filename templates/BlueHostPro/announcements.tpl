{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.announcementstitle}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item active">{$LANG.announcementstitle}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-8">
                {if $announcements && count($announcements) > 0}
                    {foreach from=$announcements item=announcement}
                        <article class="card mb-3">
                            <div class="card-body p-4">
                                <div class="d-flex align-items-center gap-2 mb-2">
                                    <i class="bi bi-megaphone text-primary"></i>
                                    <small class="text-muted">{$announcement.date}</small>
                                </div>
                                <h4 class="fw-800 mb-2"><a href="{$WEB_ROOT}/announcements.php?id={$announcement.id}" class="text-decoration-none">{$announcement.title}</a></h4>
                                <div class="text-muted">
                                    {$announcement.summary|default:$announcement.text|strip_tags|truncate:240}
                                </div>
                                <a href="{$WEB_ROOT}/announcements.php?id={$announcement.id}" class="btn btn-link p-0 mt-2">{$LANG.readmore|default:'Read More'} <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </article>
                    {/foreach}

                    {if $pagination}
                        <div class="d-flex justify-content-center mt-4">{$pagination}</div>
                    {/if}
                {else}
                    <div class="empty-state">
                        <div class="empty-icon"><i class="bi bi-megaphone"></i></div>
                        <h5>{$LANG.announcementsnone|default:'No announcements yet'}</h5>
                        <p class="text-muted">{$LANG.announcementsdesc|default:'Important announcements will appear here.'}</p>
                    </div>
                {/if}
            </div>

            <div class="col-lg-4">
                <div class="card">
                    <div class="card-header"><h6 class="card-title mb-0"><i class="bi bi-rss text-primary me-1"></i>{$LANG.announcementsrss|default:'RSS Feed'}</h6></div>
                    <div class="card-body">
                        <p class="text-muted small">{$LANG.announcementsrssdesc|default:'Subscribe to our RSS feed to stay up-to-date.'}</p>
                        <a href="{$WEB_ROOT}/announcementsrss.php" class="btn btn-outline-primary btn-sm w-100"><i class="bi bi-rss me-1"></i>{$LANG.announcementssubscribe|default:'Subscribe to RSS'}</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
