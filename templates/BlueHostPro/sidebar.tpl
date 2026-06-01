{*
 * BlueHostPro Sidebar Renderer
 * Renders WHMCS primary/secondary sidebar nav object
 *}
{if $sidebar && $sidebar->hasChildren()}
<aside class="client-sidebar">
    {foreach $sidebar->getChildren() as $childItem}
        {if $childItem->getChildren() && count($childItem->getChildren()) > 0}
        <div class="sidebar-block">
            <h6 class="sidebar-title">
                {if $childItem->getIcon()}<i class="{$childItem->getIcon()}"></i>{/if}
                {$childItem->getLabel()}
            </h6>
            <ul class="sidebar-menu">
                {foreach $childItem->getChildren() as $subItem}
                <li class="{if $subItem->isActive()}active{/if} {if $subItem->isDisabled()}disabled{/if}">
                    <a href="{$subItem->getUri()}">
                        {if $subItem->getIcon()}<i class="{$subItem->getIcon()}"></i>{/if}
                        <span>{$subItem->getLabel()}</span>
                        {if $subItem->getBadge()}<span class="sidebar-badge">{$subItem->getBadge()}</span>{/if}
                    </a>
                </li>
                {/foreach}
            </ul>
        </div>
        {else}
        <div class="sidebar-block">
            <a href="{$childItem->getUri()}" class="sidebar-link {if $childItem->isActive()}active{/if}">
                {if $childItem->getIcon()}<i class="{$childItem->getIcon()}"></i>{/if}
                <span>{$childItem->getLabel()}</span>
                {if $childItem->getBadge()}<span class="sidebar-badge">{$childItem->getBadge()}</span>{/if}
            </a>
        </div>
        {/if}
    {/foreach}
</aside>
{/if}
