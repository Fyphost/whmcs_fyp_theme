# Fonts

The BlueHostPro theme uses the **Inter** typeface, loaded from Google Fonts via CDN in `header.tpl`:

```html
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
```

If you prefer to self-host Inter for offline / GDPR compliance, download the latest TTF or WOFF2 files from:

- https://rsms.me/inter/
- https://fonts.google.com/specimen/Inter

Place them in this folder, then update `css/theme.css` `--bhp-font` and add an `@font-face` block:

```css
@font-face {
    font-family: 'Inter';
    src: url('../fonts/Inter-Regular.woff2') format('woff2');
    font-weight: 400;
    font-display: swap;
}
```

Repeat for weights 500, 600, 700 and 800.
