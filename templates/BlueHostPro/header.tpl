<!DOCTYPE html>
<html lang="{$activeLocale.languageCode|default:'en'}" dir="{if $LANG.locale_direction eq 'rtl'}rtl{else}ltr{/if}">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="theme-color" content="#2563EB">
    <meta name="csrf-token" content="{$token}">
    {if $kbarticle.summary}<meta name="description" content="{$kbarticle.summary}">{/if}
    {if $pagedescription}<meta name="description" content="{$pagedescription}">{/if}

    <title>{if $kbarticle}{$kbarticle.title} - {/if}{if $pagetitle}{$pagetitle} - {/if}{$companyname}</title>

    <link rel="shortcut icon" href="{$WEB_ROOT}/templates/{$template}/assets/images/favicon.svg">
    <link rel="icon" type="image/svg+xml" href="{$WEB_ROOT}/templates/{$template}/assets/images/favicon.svg">

    {* Bootstrap 5 *}
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    {* Bootstrap Icons *}
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css">

    {* Inter Font *}
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    {* Theme CSS *}
    <link href="{$WEB_ROOT}/templates/{$template}/css/theme.css" rel="stylesheet">
    <link href="{$WEB_ROOT}/templates/{$template}/css/components.css" rel="stylesheet">
    <link href="{$WEB_ROOT}/templates/{$template}/css/orderform.css" rel="stylesheet">
    <link href="{$WEB_ROOT}/templates/{$template}/css/responsive.css" rel="stylesheet">

    {if $bodyclass eq 'homepage'}
    <link rel="canonical" href="{$WEB_ROOT}/">
    {/if}

    {$headoutput}
</head>
<body class="{$bodyclass} template-bluehostpro">

{if $inClientArea && $loggedin}
    {assign var="isClientArea" value=true}
{/if}

<a class="visually-hidden-focusable skip-link" href="#main-content">{$LANG.skiptomaincontent|default:'Skip to main content'}</a>

{* ============= TOP BAR ============= *}
<div class="topbar d-none d-md-block">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center">
            <div class="topbar-info">
                <span class="me-3"><i class="bi bi-telephone-fill"></i> +1 (800) 555-0199</span>
                <span class="me-3"><i class="bi bi-envelope-fill"></i> support@bluehostpro.com</span>
                <span><i class="bi bi-geo-alt-fill"></i> 24/7 Global Support</span>
            </div>
            <div class="topbar-actions">
                {if $languagechangeenabled && count($locales) > 1}
                <div class="dropdown d-inline-block me-3">
                    <a class="dropdown-toggle text-decoration-none" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-globe2"></i> {$activeLocale.localisedName|default:'English'}
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        {foreach $locales as $locale}
                            <li><a class="dropdown-item" href="{$smarty.server.PHP_SELF|escape}?{$smarty.server.QUERY_STRING|regex_replace:'/&?language=[^&]*/':''|escape}&language={$locale.language|escape}">{$locale.localisedName}</a></li>
                        {/foreach}
                    </ul>
                </div>
                {/if}

                {if $loggedin}
                    <a href="{$WEB_ROOT}/clientarea.php" class="text-decoration-none me-3"><i class="bi bi-person-circle"></i> {$LANG.clientarealink}</a>
                    <a href="{$WEB_ROOT}/logout.php" class="text-decoration-none"><i class="bi bi-box-arrow-right"></i> {$LANG.logout}</a>
                {else}
                    <a href="{$WEB_ROOT}/login.php" class="text-decoration-none me-3"><i class="bi bi-box-arrow-in-right"></i> {$LANG.login}</a>
                    <a href="{$WEB_ROOT}/register.php" class="text-decoration-none"><i class="bi bi-person-plus"></i> {$LANG.register}</a>
                {/if}
            </div>
        </div>
    </div>
</div>

{* ============= MAIN HEADER ============= *}
<header class="site-header sticky-top" id="siteHeader">
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="{$WEB_ROOT}/">
                <img src="{$WEB_ROOT}/templates/{$template}/assets/images/logo.svg" alt="{$companyname}" height="38">
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-controls="mainNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="mainNav">
                <ul class="navbar-nav mx-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="{$WEB_ROOT}/">{$LANG.navhome|default:'Home'}</a>
                    </li>

                    {* Hosting Mega Menu *}
                    <li class="nav-item dropdown has-megamenu">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown" role="button" aria-expanded="false">{$LANG.navhosting|default:'Hosting'}</a>
                        <div class="dropdown-menu megamenu">
                            <div class="row g-4">
                                <div class="col-md-3">
                                    <h6 class="megamenu-title">Web Hosting</h6>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=1"><i class="bi bi-globe text-primary"></i> Shared Hosting</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=2"><i class="bi bi-people text-primary"></i> Reseller Hosting</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=3"><i class="bi bi-wordpress text-primary"></i> WordPress Hosting</a>
                                </div>
                                <div class="col-md-3">
                                    <h6 class="megamenu-title">Servers</h6>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=4"><i class="bi bi-hdd-stack text-primary"></i> VPS Hosting</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=5"><i class="bi bi-server text-primary"></i> Dedicated Servers</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=6"><i class="bi bi-cloud text-primary"></i> Cloud Hosting</a>
                                </div>
                                <div class="col-md-3">
                                    <h6 class="megamenu-title">Domains</h6>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/domainchecker.php"><i class="bi bi-search text-primary"></i> Domain Search</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/domainchecker.php?transfer=1"><i class="bi bi-arrow-left-right text-primary"></i> Domain Transfer</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?a=add&domain=register"><i class="bi bi-plus-circle text-primary"></i> Register Domain</a>
                                </div>
                                <div class="col-md-3">
                                    <h6 class="megamenu-title">Add-Ons</h6>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=addons"><i class="bi bi-shield-lock text-primary"></i> SSL Certificates</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=email"><i class="bi bi-envelope text-primary"></i> Email Hosting</a>
                                    <a class="dropdown-item" href="{$WEB_ROOT}/cart.php?gid=backup"><i class="bi bi-cloud-arrow-up text-primary"></i> Backup Solutions</a>
                                </div>
                            </div>
                        </div>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="{$WEB_ROOT}/domainchecker.php">{$LANG.navdomains|default:'Domains'}</a>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown" role="button">{$LANG.navsupport|default:'Support'}</a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="{$WEB_ROOT}/knowledgebase.php"><i class="bi bi-book"></i> {$LANG.knowledgebase}</a></li>
                            <li><a class="dropdown-item" href="{$WEB_ROOT}/announcements.php"><i class="bi bi-megaphone"></i> {$LANG.announcementstitle}</a></li>
                            <li><a class="dropdown-item" href="{$WEB_ROOT}/serverstatus.php"><i class="bi bi-activity"></i> {$LANG.networkstatustitle}</a></li>
                            <li><a class="dropdown-item" href="{$WEB_ROOT}/downloads.php"><i class="bi bi-download"></i> {$LANG.downloadstitle}</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="{$WEB_ROOT}/submitticket.php"><i class="bi bi-life-preserver"></i> {$LANG.opennewticket}</a></li>
                        </ul>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="{$WEB_ROOT}/contact.php">{$LANG.contactus}</a>
                    </li>
                </ul>

                <div class="d-flex align-items-center gap-2">
                    {if $loggedin}
                        <a class="btn btn-outline-primary btn-sm" href="{$WEB_ROOT}/clientarea.php">
                            <i class="bi bi-grid-3x3-gap"></i> {$LANG.clientareanavhome|default:'Dashboard'}
                        </a>
                        <a class="btn btn-primary btn-sm" href="{$WEB_ROOT}/cart.php">
                            <i class="bi bi-cart3"></i> {$LANG.cartcheckout|default:'Cart'}
                            {if $cartitemcount}<span class="badge bg-light text-primary ms-1">{$cartitemcount}</span>{/if}
                        </a>
                    {else}
                        <a class="btn btn-outline-primary btn-sm" href="{$WEB_ROOT}/login.php">
                            <i class="bi bi-person"></i> {$LANG.login}
                        </a>
                        <a class="btn btn-primary btn-sm" href="{$WEB_ROOT}/cart.php">
                            <i class="bi bi-cart3"></i> {$LANG.cartcheckout|default:'Cart'}
                            {if $cartitemcount}<span class="badge bg-light text-primary ms-1">{$cartitemcount}</span>{/if}
                        </a>
                    {/if}
                </div>
            </div>
        </div>
    </nav>
</header>

{* ============= MAIN CONTENT WRAPPER ============= *}
<main id="main-content" class="main-content">
{if $primarySidebar->hasChildren() || $secondarySidebar->hasChildren()}
    {* Sidebar layouts handled by individual templates *}
{/if}
