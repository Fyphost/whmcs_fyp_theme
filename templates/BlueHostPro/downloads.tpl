{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.downloadstitle}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item active">{$LANG.downloadstitle}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        {if $categories && count($categories) > 0}
            <div class="row g-3 mb-5">
                {foreach from=$categories item=category}
                    <div class="col-md-6 col-lg-4">
                        <a href="{$WEB_ROOT}/downloads.php?action=displaycat&catid={$category.id}" class="text-decoration-none">
                            <div class="feature-card h-100">
                                <div class="feature-icon"><i class="bi bi-folder"></i></div>
                                <h6 class="fw-700 mb-1">{$category.name}</h6>
                                <small class="text-muted">{$category.numdownloads} {$LANG.downloadsfiles|default:'file(s)'}</small>
                                {if $category.description}<p class="text-muted small mt-2 mb-0">{$category.description|truncate:100}</p>{/if}
                            </div>
                        </a>
                    </div>
                {/foreach}
            </div>
        {/if}

        {if $downloads}
            <h5 class="fw-700 mb-3">{$LANG.downloadspopular|default:'Popular Downloads'}</h5>
            <div class="card">
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th>{$LANG.downloadname|default:'Name'}</th>
                                <th>{$LANG.downloadcategory|default:'Category'}</th>
                                <th>{$LANG.downloads|default:'Downloads'}</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                        {foreach from=$downloads item=download}
                            <tr>
                                <td><i class="bi bi-file-earmark-arrow-down text-primary me-1"></i><strong>{$download.title}</strong>{if $download.description}<div class="text-muted small">{$download.description|truncate:100}</div>{/if}</td>
                                <td class="small">{$download.category}</td>
                                <td class="small">{$download.downloads}</td>
                                <td><a href="{$WEB_ROOT}/dl.php?type=d&id={$download.id}" class="btn btn-sm btn-primary"><i class="bi bi-download me-1"></i>{$LANG.download|default:'Download'}</a></td>
                            </tr>
                        {/foreach}
                        </tbody>
                    </table>
                </div>
            </div>
        {/if}

        {if (!$downloads || count($downloads) eq 0) && (!$categories || count($categories) eq 0)}
            <div class="empty-state">
                <div class="empty-icon"><i class="bi bi-cloud-download"></i></div>
                <h5>{$LANG.downloadsnone|default:'No downloads available'}</h5>
                <p class="text-muted">{$LANG.downloadsempty|default:'Check back soon for new downloads.'}</p>
            </div>
        {/if}
    </div>
</section>

{include file="$template/footer.tpl"}
