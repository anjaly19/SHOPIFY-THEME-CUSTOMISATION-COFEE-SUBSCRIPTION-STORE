# Brew & Bean: Shopify theme (Liquid)

A coffee-subscription storefront built on Shopify's open-source [Dawn](https://github.com/Shopify/dawn) theme. This repo adds a **custom navigation header** and a **schema-driven landing page**, written in Liquid, HTML, CSS and vanilla JavaScript.

> Brew & Bean is a fictional brand created for a portfolio project. Sample reviews and products are placeholders.

## What I built

| Area | Files |
|---|---|
| Custom navigation (3-level dropdowns, mobile menu, active states, CTA button) | `sections/brew-header.liquid`, `assets/brew-header.css`, `assets/brew-header.js`, `sections/header-group.json` |
| Landing page template | `templates/page.landing.json` |
| 6 reusable landing sections, each editable in the theme editor via `{% schema %}` | `sections/brew-hero.liquid`, `brew-featured-collection`, `brew-benefits`, `brew-testimonials`, `brew-faq`, `brew-signup` |
| 3 reusable snippets | `snippets/brew-image.liquid`, `brew-stock-badge.liquid`, `brew-icon.liquid` |
| Brand styling | `assets/brew-landing.css`, colour schemes in `config/settings_data.json` |
| Sample data and tooling | `data/products.csv`, `scripts/lighthouse.sh`, `.github/workflows/theme-check.yml` |

Everything else is unmodified Dawn.

## Features

**Navigation**
- Renders any Shopify menu with up to three levels using `linklists` and nested `link.links` loops
- Current-page styling via `link.active`, `link.child_active`, `link.current` (with `aria-current`)
- Hover/focus dropdowns on desktop; tap-to-expand sub-menus and a slide-down panel on mobile
- Keyboard support: Escape closes menus, visible focus rings, proper `aria-expanded` and `aria-controls`
- Highlighted call-to-action button, configurable in the theme editor

**Landing page**
- Hero with image, stamp and two buttons
- Featured collection with a low-stock / sold-out / sale / new badge (`snippets/brew-stock-badge.liquid`, based on `variant.inventory_quantity`)
- Benefits list built from repeatable blocks with an icon picker
- Testimonials from blocks with a star rating
- FAQ accordion using native `<details>` plus **FAQPage JSON-LD** structured data for SEO
- Email signup using Shopify's `{% form 'customer' %}`, tagging subscribers `newsletter, landing-page`, with error and success states

**Engineering**
- Responsive images with `srcset`, `sizes`, and explicit dimensions to avoid layout shift
- Hero image eager-loaded, all others lazy
- Respects `prefers-reduced-motion`, keyboard focus styles, semantic landmarks
- Passes Shopify Theme Check with no errors; CI runs it on every push

## Getting started

Requirements: Node.js 18+, a free [Shopify Partner](https://partners.shopify.com) account and a development store.

```bash
npm install -g @shopify/cli
git clone <this-repo> && cd <this-repo>
shopify theme dev --store your-store.myshopify.com
```

Then follow [docs/SETUP.md](docs/SETUP.md) to import products, create collections, build the menu and assign the `landing` template to a page.

To push to your store: `shopify theme push --unpublished`.

## Measuring performance

```bash
./scripts/lighthouse.sh https://your-store.myshopify.com/pages/landing before
```

Record results in [docs/PERFORMANCE.md](docs/PERFORMANCE.md). Only quote numbers you measured.

## Screenshots

Add screenshots to `docs/screenshots/` and link them here:
- Desktop landing page
- Mobile landing page
- Open dropdown navigation
- Theme editor showing editable sections

## Credits and licence

Built on Dawn, (c) Shopify Inc., used under the terms in [LICENSE.md](LICENSE.md): themes derived from Dawn may only be used to integrate with Shopify. Custom code in this repo follows the same terms.
