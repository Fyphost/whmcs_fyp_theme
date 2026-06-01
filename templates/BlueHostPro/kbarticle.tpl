{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$kbarticle.title}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/knowledgebase.php">{$LANG.knowledgebase}</a></li>
                {if $kbarticle.category}<li class="breadcrumb-item"><a href="{$WEB_ROOT}/knowledgebase.php?action=displaycat&catid={$kbarticle.parentcat}">{$kbarticle.category}</a></li>{/if}
                <li class="breadcrumb-item active">{$kbarticle.title|truncate:40}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-8">
                <article class="card">
                    <div class="card-body p-4">
                        <h2 class="fw-800 mb-3">{$kbarticle.title}</h2>
                        <div class="text-muted small mb-4">
                            <i class="bi bi-eye"></i> {$kbarticle.views} views
                            &middot; <i class="bi bi-clock"></i> {$LANG.kblastupdated|default:'Updated'}: {$kbarticle.date}
                        </div>

                        <hr>

                        <div class="kb-content">
                            {$kbarticle.article}
                        </div>

                        <hr class="my-4">

                        {* Vote *}
                        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                            <div>
                                <strong>{$LANG.kbarticlerate|default:'Was this article helpful?'}</strong>
                                <div class="d-inline-flex gap-2 ms-2">
                                    <a href="{$smarty.server.PHP_SELF}?action=displayarticle&id={$kbarticle.id}&vote=1" class="btn btn-sm btn-outline-primary"><i class="bi bi-hand-thumbs-up me-1"></i>Yes</a>
                                    <a href="{$smarty.server.PHP_SELF}?action=displayarticle&id={$kbarticle.id}&vote=0" class="btn btn-sm btn-outline-primary"><i class="bi bi-hand-thumbs-down me-1"></i>No</a>
                                </div>
                            </div>
                            <small class="text-muted">{$kbarticle.useful|default:0} {$LANG.kbusefulratings|default:'people found this article useful'}</small>
                        </div>
                    </div>
                </article>

                {* Related *}
                {if $relatedarticles}
                    <h6 class="fw-700 mt-4 mb-3">{$LANG.kbrelated|default:'Related Articles'}</h6>
                    <div class="row g-3">
                        {foreach from=$relatedarticles item=related}
                            <div class="col-md-6">
                                <a href="{$WEB_ROOT}/knowledgebase.php?action=displayarticle&id={$related.id}" class="list-item-card text-decoration-none d-block">
                                    <h6 class="fw-700"><i class="bi bi-file-text text-primary me-1"></i>{$related.title}</h6>
                                </a>
                            </div>
                        {/foreach}
                    </div>
                {/if}
            </div>

            <div class="col-lg-4">
                <div class="card">
                    <div class="card-header"><h6 class="card-title mb-0">{$LANG.kbcategories|default:'Categories'}</h6></div>
                    <ul class="list-group list-group-flush">
                        {foreach from=$categories item=cat}
                            <li class="list-group-item">
                                <a href="{$WEB_ROOT}/knowledgebase.php?action=displaycat&catid={$cat.id}" class="text-decoration-none">
                                    <i class="bi bi-folder me-1"></i>{$cat.name}
                                </a>
                            </li>
                        {/foreach}
                    </ul>
                </div>
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
