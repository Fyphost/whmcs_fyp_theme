{include file="$template/header.tpl"}

<div class="page-header">
    <div class="container">
        <h1 class="page-title">{$LANG.domainsearchresults|default:'Domain Search Results'}</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a></li>
                <li class="breadcrumb-item"><a href="{$WEB_ROOT}/domainchecker.php">{$LANG.navdomains|default:'Domains'}</a></li>
                <li class="breadcrumb-item active">{$LANG.searchresults|default:'Results'}</li>
            </ol>
        </nav>
    </div>
</div>

<section class="orderform-page">
    <div class="container">
        {* Search Bar *}
        <div class="domain-search-box mb-4">
            <form action="{$WEB_ROOT}/domainchecker.php" method="post" data-domain-search>
                <input type="hidden" name="token" value="{$token}">
                <div class="domain-search-form">
                    <input type="text" class="form-control" name="domain" placeholder="example.com" autocomplete="off" value="{$searchterm|escape}" required>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-search me-1"></i> Search</button>
                </div>
            </form>
        </div>

        {if $primaryresult}
            {* Primary Result *}
            <div class="card mb-4">
                <div class="card-body">
                    <h5 class="fw-700 mb-3">{$LANG.primaryresult|default:'Your search result'}</h5>
                    <div class="domain-result {if $primaryresult.status eq 'available'}available{else}unavailable{/if}">
                        <div>
                            <div class="domain-name">{$primaryresult.domain|default:$searchterm}</div>
                            <span class="availability">
                                {if $primaryresult.status eq 'available'}
                                    <i class="bi bi-check2-circle"></i> {$LANG.domainavailable|default:'Available'}
                                {else}
                                    <i class="bi bi-x-circle"></i> {$LANG.domainunavailable|default:'Unavailable'}
                                {/if}
                            </span>
                        </div>
                        {if $primaryresult.status eq 'available'}
                            <div class="d-flex align-items-center gap-2">
                                <div class="domain-price">{$primaryresult.price|default:'$9.99'}/yr</div>
                                <form action="{$WEB_ROOT}/cart.php" method="post" class="d-inline">
                                    <input type="hidden" name="a" value="add">
                                    <input type="hidden" name="domain" value="register">
                                    <input type="hidden" name="query" value="{$primaryresult.domain}">
                                    <button type="submit" class="btn btn-primary btn-sm">
                                        <i class="bi bi-cart-plus me-1"></i>{$LANG.cartaddtocart|default:'Add to Cart'}
                                    </button>
                                </form>
                            </div>
                        {else}
                            <a href="{$WEB_ROOT}/whois.php?domain={$primaryresult.domain}" class="btn btn-outline-primary btn-sm">{$LANG.whois|default:'WHOIS'}</a>
                        {/if}
                    </div>
                </div>
            </div>
        {/if}

        {* Suggestions / Other TLDs *}
        {if $suggestions || $alternatives}
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="card-title mb-0"><i class="bi bi-stars text-primary me-1"></i>{$LANG.domainsuggestions|default:'Other available extensions'}</h5>
                </div>
                <div class="card-body">
                    {foreach from=$suggestions|default:$alternatives item=alt}
                        <div class="domain-result available">
                            <div>
                                <div class="domain-name">{$alt.domain}</div>
                                <span class="availability"><i class="bi bi-check2-circle"></i> {$LANG.domainavailable|default:'Available'}</span>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <div class="domain-price">{$alt.price|default:'$9.99'}/yr</div>
                                <form action="{$WEB_ROOT}/cart.php" method="post" class="d-inline">
                                    <input type="hidden" name="a" value="add">
                                    <input type="hidden" name="domain" value="register">
                                    <input type="hidden" name="query" value="{$alt.domain}">
                                    <button type="submit" class="btn btn-outline-primary btn-sm">
                                        <i class="bi bi-cart-plus me-1"></i>{$LANG.cartaddtocart|default:'Add to Cart'}
                                    </button>
                                </form>
                            </div>
                        </div>
                    {/foreach}
                </div>
            </div>
        {/if}

        {* Continue to Order *}
        <div class="text-center">
            <a href="{$WEB_ROOT}/cart.php?a=view" class="btn btn-primary btn-lg">
                {$LANG.cartcheckout|default:'View Cart'} <i class="bi bi-arrow-right ms-1"></i>
            </a>
        </div>
    </div>
</section>

{include file="$template/footer.tpl"}
