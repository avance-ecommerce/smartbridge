# SmartBridge

**The AI-assisted inriver PIM → Optimizely Commerce connector.**

SmartBridge syncs your product data and media from inriver into the Optimizely Commerce catalog — installed from NuGet, configured in an afternoon, not integrated over months. AI assists where integrations hurt most: proposing your field mappings at setup, and enriching your content as it flows.

> **Status: Early access.** We are onboarding design partners. [Contact us](#support--contact) to join.

---

## Why SmartBridge

Optimizely's official inriver connector is deprecated. The alternatives are custom agency builds on every project or generic iPaaS subscriptions with weeks of setup. SmartBridge is a product instead: a supported, self-serve connector built by people who work with both platforms.

- **Everything except price and stock.** Products, variants, category structure, relations, attributes, and media — images and documents included — flow from your inriver channel into your Optimizely Commerce catalog.
- **AI-assisted mapping setup.** SmartBridge reads your inriver model and your Optimizely content types and proposes the field, CVL, and category mappings for you. You review and approve every mapping — nothing syncs that you didn't sign off.
- **Alt-text module (add-on).** Product images receive AI-generated, multi-language alt text as they sync — with product context, cached so unchanged images never spend a token twice.
- **Built for DXP.** Runs as standard Optimizely scheduled jobs inside your site. No middleware, no extra hosting, works in dev/stage/prod out of the box.
- **A dashboard you can trust.** See every sync run, every entity, every error — with retry — right in the Optimizely admin UI.

## Your data stays yours

SmartBridge is designed so that **your product data never leaves your infrastructure**:

- Sync runs entirely inside *your* Optimizely site, reading from *your* inriver tenant.
- All AI features use **your own Azure OpenAI subscription** (your keys, your tenant, EU Data Zone supported). No product data ever flows through our servers.
- The mapping assistant sends only schema metadata (field names and types) to your AI endpoint — never product content.
- If your AI endpoint is unavailable, your sync still runs. AI enriches; it never blocks.

See the diagrams in [`diagrams/`](diagrams/) for the full picture.

## How it works

```
inriver PIM ──REST──▶ SmartBridge (inside your Optimizely site) ──▶ Commerce catalog + media
                              │
                              └╌╌▶ Your Azure OpenAI (mapping proposals & alt-text)
```

1. **Connect** — enter your inriver API details and pick a channel; enter your Azure OpenAI endpoint. Test both with one click.
2. **Map** — the AI mapping assistant proposes your mappings; you approve, adjust, or reject each one in the Mapping Studio.
3. **Sync** — scheduled delta syncs keep the catalog current; a nightly reconciliation guarantees nothing is missed.

## Requirements

- Optimizely CMS 12 or 13 with Optimizely Commerce (Commerce Connect)
- inriver PIM (SaaS) with REST API access
- An Azure OpenAI deployment for the AI features (we recommend an EU Data Zone deployment; setup guide included)
- A SmartBridge license for production domains — development and staging environments run free

## Installation

SmartBridge is distributed through the [Optimizely NuGet feed](https://nuget.optimizely.com).

```
dotnet add package SmartBridge.Optimizely.InriverConnector
```

Then open **SmartBridge** in the CMS admin menu and follow the setup wizard. Full documentation lives in [`docs/`](docs/).

## Licensing & pricing

SmartBridge is commercial software, licensed per production site.

- Free on development and staging domains.
- **Free for Optimizely and inriver partners** on demo and development sites.
- 3-month money-back guarantee.

Contact us for pricing and a demo against your own inriver model — the mapping assistant demo takes 30 minutes.

## Support & contact

- **Issues & feature requests:** use this repository's issue tracker.
- **Licensing, demos, design-partner program:** contact Juan — *(contact details coming with early access launch)*.

---

© 2026 SmartBridge. All rights reserved. SmartBridge is an independent product and is not affiliated with Optimizely or inriver.
