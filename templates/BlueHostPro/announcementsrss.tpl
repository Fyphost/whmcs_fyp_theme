<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0">
<channel>
    <title>{$companyname} - {$LANG.announcementstitle}</title>
    <link>{$WEB_ROOT}/announcements.php</link>
    <description>{$LANG.announcementsrssdesc|default:'Latest announcements'}</description>
    <language>{$activeLocale.languageCode|default:'en'}</language>
    {foreach from=$announcements item=announcement}
        <item>
            <title>{$announcement.title|escape}</title>
            <link>{$WEB_ROOT}/announcements.php?id={$announcement.id}</link>
            <description>{$announcement.text|escape}</description>
            <pubDate>{$announcement.date}</pubDate>
        </item>
    {/foreach}
</channel>
</rss>
