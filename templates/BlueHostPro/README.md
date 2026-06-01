# BlueHostPro - WHMCS Custom Theme

A production-ready, modern WHMCS theme designed for professional web hosting, VPS, dedicated server, domain registration, and cloud services companies.

## Features

- Clean white background with blue accents (`#2563EB`)
- Fully responsive, mobile-first design
- Sticky header with mega menu
- Multi-step custom order form (`orderforms/bluehostpro/`)
- Domain search & TLD pricing grid
- Product comparison table
- Client area dashboard with widgets
- Support for shared, reseller, VPS, dedicated, cloud hosting, domains, SSL & email
- Bootstrap 5 + Vanilla JavaScript (no frontend framework)
- Smarty templating, fully WHMCS compatible

## Compatibility

- WHMCS 8.x and the latest stable release
- Inherits from the bundled `six` system templates as a fallback for any uncustomized view
- Order form template: `bluehostpro`

## Installation

1. Copy the `templates/BlueHostPro/` folder into your WHMCS `templates/` directory.
2. Copy `templates/orderforms/bluehostpro/` to `templates/orderforms/`.
3. In the WHMCS admin area, go to *Setup → General Settings → General* and select **BlueHostPro** as the active client area template.
4. Under *Setup → General Settings → Ordering*, set the Default Order Form to **bluehostpro**.
5. Clear the template cache (`/templates_c`).

## Design System

| Token | Value |
|-------|-------|
| Primary | `#2563EB` |
| Secondary | `#1D4ED8` |
| Background | `#FFFFFF` |
| Surface | `#F8FAFC` |
| Border | `#E5E7EB` |
| Text | `#111827` |
| Radius | `8px` |
| Font | Inter, system-ui |

## File Structure

See the in-repo folder layout. All required client area, order form, support, billing, knowledgebase and homepage templates are included.

## License

MIT
