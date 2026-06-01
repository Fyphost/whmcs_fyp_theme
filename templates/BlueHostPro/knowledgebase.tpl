{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.knowledgebase}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item active">{$LANG.knowledgebase}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        {* Search *}
        <div class="domain-search-box mb-4 mx-auto">
            <form method="post" action="{$smarty.server.PHP_SELF}">
                <div class="domain-search-form">
                    <input type="text" name="search" class="form-control" placeholder="{$LANG.kbsearch|default:'Search the knowledgebase...'}" value="{$search|escape}">
                    <button type="submit" class="btn btn-primary"><i class="bi bi-search me-1"></i>{$LANG.kbsearchbutton|default:'Search'}</button>
                </div>
            </form>
        </div>

        {if $search}
            <h5 class="fw-700 mb-3">{$LANG.kbsearchresults|default:'Search Results'} - "{$search|escape}"</h5>
        {/if}

        {* Categories *}
        {if $categories && count($categories) > 0}
            <h5 class="fw-700 mb-3 mt-4">{$LANG.kbcategories|default:'Browse Categories'}</h5>
            <div class="row g-3 mb-5">
                {foreach from=$categories item=category}
                    <div class="col-md-6 col-lg-4">
                        <a href="{$WEB_ROOT}/knowledgebase.php?action=displaycat&catid={$category.id}" class="text-decoration-none">
                            <div class="feature-card h-100">
                                <div class="feature-icon"><i class="bi bi-folder"></i></div>
                                <h6 class="fw-700 mb-1">{$category.name}</h6>
                                <small class="text-muted">{$category.numarticles} {$LANG.kbarticles|default:'article(s)'}</small>
                                {if $category.description}
                                    <p class="text-muted small mt-2 mb-0">{$category.description|truncate:80}</p>
                                {/if}
                            </div>
                        </a>
                    </div>
                {/foreach}
            </div>
        {/if}

        {* Popular Articles *}
        {if $articles && count($articles) > 0}
            <h5 class="fw-700 mb-3 mt-4">
                {if $search}{$LANG.kbsearchresults|default:'Search Results'}{else}{$LANG.kbpopular|default:'Popular Articles'}{/if}
            </h5>
            <div class="row g-3">
                {foreach from=$articles item=article}
                    <div class="col-md-6">
                        <a href="{$WEB_ROOT}/knowledgebase.php?action=displayarticle&id={$article.id}" class="text-decoration-none">
                            <div class="list-item-card">
                                <h5><i class="bi bi-file-text text-primary me-1"></i>{$article.title}</h5>
                                <p class="text-muted small mb-2">{$article.summary|truncate:120}</p>
                                <div class="meta">
                                    <i class="bi bi-eye"></i> {$article.views} views
                                    {if $article.category}&middot; {$article.category}{/if}
                                </div>
                            </div>
                        </a>
                    </div>
                {/foreach}
            </div>
        {/if}

        {if (!$articles || count($articles) eq 0) && (!$categories || count($categories) eq 0)}
            <div class="empty-state">
                <div class="empty-icon"><i class="bi bi-journal-x"></i></div>
                <h5>{$LANG.kbnoarticlesfound|default:'No articles found'}</h5>
                <p class="text-muted">{$LANG.kbtryanother|default:'Try different search terms or browse our categories.'}</p>
            </div>
        {/if}
    </div>
</section>

{include file="$template/footer.tpl"}
