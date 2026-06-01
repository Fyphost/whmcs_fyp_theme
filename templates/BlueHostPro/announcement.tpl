{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$announcement.title}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/announcements.php">{$LANG.announcementstitle}</a></li>
                <li class="breadcrumb-item active">{$announcement.title|truncate:40}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-9">
                <article class="card">
                    <div class="card-body p-4">
                        <div class="d-flex align-items-center gap-2 mb-3">
                            <i class="bi bi-megaphone text-primary"></i>
                            <small class="text-muted"><i class="bi bi-calendar"></i> {$announcement.date}</small>
                        </div>
                        <h2 class="fw-800 mb-4">{$announcement.title}</h2>
                        <div class="content">
                            {$announcement.text}
                        </div>
                    </div>
                </article>

                <div class="text-center mt-4">
                    <a href="{$WEB_ROOT}/announcements.php" class="btn btn-outline-primary"><i class="bi bi-arrow-left me-1"></i>{$LANG.announcementsallannouncements|default:'All Announcements'}</a>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
