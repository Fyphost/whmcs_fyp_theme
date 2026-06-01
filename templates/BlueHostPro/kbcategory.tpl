{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$category.name}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/knowledgebase.php">{$LANG.knowledgebase}</a></li>
                <li class="breadcrumb-item active">{$category.name}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-8">
                {if $category.description}<p class="lead text-muted">{$category.description}</p>{/if}

                {* Subcategories *}
                {if $subcategories}
                    <h6 class="fw-700 mb-3">{$LANG.kbsubcategories|default:'Subcategories'}</h6>
                    <div class="row g-3 mb-4">
                        {foreach from=$subcategories item=sub}
                            <div class="col-md-6">
                                <a href="{$WEB_ROOT}/knowledgebase.php?action=displaycat&catid={$sub.id}" class="list-item-card d-block text-decoration-none">
                                    <h6 class="fw-700"><i class="bi bi-folder text-primary me-1"></i>{$sub.name}</h6>
                                    <small class="text-muted">{$sub.numarticles} articles</small>
                                </a>
                            </div>
                        {/foreach}
                    </div>
                {/if}

                {* Articles *}
                {if $articles}
                    <h6 class="fw-700 mb-3">{$LANG.kbarticles|default:'Articles'}</h6>
                    {foreach from=$articles item=article}
                        <a href="{$WEB_ROOT}/knowledgebase.php?action=displayarticle&id={$article.id}" class="list-item-card text-decoration-none">
                            <h5><i class="bi bi-file-text text-primary me-1"></i>{$article.title}</h5>
                            <p class="text-muted small mb-2">{$article.summary|truncate:140}</p>
                            <div class="meta"><i class="bi bi-eye"></i> {$article.views} views &middot; {$article.date}</div>
                        </a>
                    {/foreach}
                {/if}
            </div>

            <div class="col-lg-4">
                <div class="card">
                    <div class="card-header"><h6 class="card-title mb-0">{$LANG.kbcategories|default:'All Categories'}</h6></div>
                    <ul class="list-group list-group-flush">
                        {foreach from=$allcategories item=cat}
                            <li class="list-group-item">
                                <a href="{$WEB_ROOT}/knowledgebase.php?action=displaycat&catid={$cat.id}" class="text-decoration-none {if $cat.id eq $category.id}fw-700 text-primary{/if}">
                                    <i class="bi bi-folder me-1"></i>{$cat.name} <small class="text-muted">({$cat.numarticles})</small>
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
