{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.whois|default:'WHOIS Lookup'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item active">WHOIS</li>
            </ol>
        </nav>
    </div>
</div>

<section class="section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card mb-4">
                    <div class="card-body">
                        <form method="get" action="{$smarty.server.PHP_SELF}">
                            <div class="domain-search-form">
                                <input type="text" name="domain" class="form-control" placeholder="example.com" value="{$domain|escape}" required>
                                <button type="submit" class="btn btn-primary"><i class="bi bi-search me-1"></i>{$LANG.whoislookup|default:'Lookup'}</button>
                            </div>
                        </form>
                    </div>
                </div>

                {if $whoisresult}
                    <div class="card">
                        <div class="card-header"><h5 class="card-title mb-0"><i class="bi bi-info-circle text-primary me-1"></i>{$LANG.whoisresults|default:'WHOIS Results'} - {$domain|escape}</h5></div>
                        <div class="card-body">
                            <pre class="bg-soft p-3 rounded-3 small mb-0" style="white-space:pre-wrap;word-break:break-word;">{$whoisresult|escape}</pre>
                        </div>
                    </div>
                {/if}
            </div>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
