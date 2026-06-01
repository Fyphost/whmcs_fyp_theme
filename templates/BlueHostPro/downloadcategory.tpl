{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$category.name}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/downloads.php">{$LANG.downloadstitle}</a></li>
                <li class="breadcrumb-item active">{$category.name}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        {if $category.description}<p class="lead text-muted">{$category.description}</p>{/if}

        {if $subcategories}
            <h6 class="fw-700 mb-3">{$LANG.downloadssubcategories|default:'Subcategories'}</h6>
            <div class="row g-3 mb-4">
                {foreach from=$subcategories item=sub}
                    <div class="col-md-6 col-lg-4">
                        <a href="{$WEB_ROOT}/downloads.php?action=displaycat&catid={$sub.id}" class="text-decoration-none">
                            <div class="feature-card h-100">
                                <div class="feature-icon"><i class="bi bi-folder"></i></div>
                                <h6 class="fw-700 mb-1">{$sub.name}</h6>
                                <small class="text-muted">{$sub.numdownloads} files</small>
                            </div>
                        </a>
                    </div>
                {/foreach}
            </div>
        {/if}

        {if $downloads}
            <div class="card">
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr><th>{$LANG.downloadname|default:'Name'}</th><th>{$LANG.downloads|default:'Downloads'}</th><th></th></tr>
                        </thead>
                        <tbody>
                        {foreach from=$downloads item=download}
                            <tr>
                                <td><i class="bi bi-file-earmark-arrow-down text-primary me-1"></i><strong>{$download.title}</strong>{if $download.description}<div class="text-muted small">{$download.description|truncate:120}</div>{/if}</td>
                                <td class="small">{$download.downloads}</td>
                                <td><a href="{$WEB_ROOT}/dl.php?type=d&id={$download.id}" class="btn btn-sm btn-primary"><i class="bi bi-download me-1"></i>{$LANG.download|default:'Download'}</a></td>
                            </tr>
                        {/foreach}
                        </tbody>
                    </table>
                </div>
            </div>
        {/if}
    </div>
</section>

{include file="$template/footer.tpl"}
