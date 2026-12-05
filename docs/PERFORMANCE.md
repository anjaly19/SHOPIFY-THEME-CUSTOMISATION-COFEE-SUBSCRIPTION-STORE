# Performance log

Fill this in with **real measurements**. Run `./scripts/lighthouse.sh <url> before` on the stock Dawn page, then again with `after` once optimised.
(Remove the storefront password first, or you will be measuring the password page.)

| Metric (mobile) | Before | After |
|---|---|---|
| Performance | | |
| Accessibility | | |
| Best practices | | |
| SEO | | |
| LCP | | |
| CLS | | |
| TBT | | |
| Page weight (KB) | | |

## Optimisations built into this theme
- `snippets/brew-image.liquid` outputs `srcset` + `sizes` and explicit `width`/`height` on every image (prevents layout shift).
- Hero image is `eager` with `fetchpriority="high"`; every other image is `lazy`.
- FAQ is native `<details>`, so no JavaScript is needed for the accordion.
- The navigation script is about 70 lines and deferred.
- Section CSS is scoped to one small file loaded only by the sections that use it.
