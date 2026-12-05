# Store setup (about 30 minutes)

Theme code can't create store content, so do these admin steps once.

## 1. Create the development store
1. Sign up at partners.shopify.com (free).
2. **Stores > Add store > Create development store**. Pick "Test and build".

## 2. Import sample products
**Products > Import** and upload `data/products.csv`. It creates 9 products across beans, gear and a subscription, with inventory set so the low-stock and sold-out badges show up.
If inventory quantities don't import, set them in **Products > Inventory** (use 3 for Ethiopia, 0 for Kenya, 4 for House Espresso).
Add product photos yourself (Unsplash is fine for a demo store).

## 3. Create collections
**Products > Collections > Create collection** (automated, by tag):

| Collection | Condition |
|---|---|
| Beans | Product tag is equal to `beans` |
| Gear | Product tag is equal to `gear` |
| Subscriptions | Product tag is equal to `subscription` |

## 4. Build the navigation (the admin half of the nav work)
**Content > Menus > Main menu**. Match this structure (the header supports three levels):

```
Home
Shop
 |- Beans            -> Collection: Beans
 |- Gear             -> Collection: Gear
 |- Subscriptions    -> Collection: Subscriptions
Our story            -> Page: About (create a simple page)
Contact              -> Page: Contact
```

The theme side lives in `sections/brew-header.liquid`:
- loops over `linklists[section.settings.menu].links` and each link's child `links`
- marks the current section with `link.active` / `link.child_active` and sets `aria-current` with `link.current`
- renders the highlighted "Start a subscription" button from a theme-editor setting
- collapses into a mobile menu with expandable sub-menus (`assets/brew-header.js`)

## 5. Create the landing page
1. **Content > Pages > Add page**, title "Landing".
2. In **Theme template**, choose `landing`. Save. URL: `/pages/landing`.
3. In **Online Store > Themes > Customize**, open the Landing page template and edit hero image, collection, and copy.
4. Pick your Beans collection in the **Brew featured collection** section.

## 6. Make the landing page the homepage (optional)
Copy the sections from `templates/page.landing.json` into `templates/index.json`, or link the logo to `/pages/landing`.
