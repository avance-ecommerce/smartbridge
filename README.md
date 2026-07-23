# SmartBridge

**The AI-assisted inriver PIM → Optimizely Commerce connector.**

SmartBridge syncs your product data and media from inriver into the Optimizely Commerce catalog — distributed via NuGet, configured in an afternoon, not integrated over months. AI assists where integrations hurt most: proposing your field mappings at setup, checked against your real inriver model and Optimizely content types before you ever see them.

> **Status: Early Access beta.** Free to use during the beta — including on production sites — under the EULA packaged with the release. Commercial licensing from €450/month arrives at 1.0. [Contact us](#support--contact) to get started or ask questions.

---

## Why SmartBridge

Optimizely's official inriver connector is deprecated. The alternatives are custom agency builds on every project or generic iPaaS subscriptions with weeks of setup. SmartBridge is a product instead: a supported, self-serve connector built by people who work with both platforms.

- **Everything except price and stock.** Products, variants, category structure, relations, attributes, and media — images and documents included — flow from your inriver channel into your Optimizely Commerce catalog, with both new records and updates to existing ones handled automatically.
- **AI-assisted mapping, with a guard against nonsense.** A companion mapping tool reads your inriver model and your Optimizely content types and proposes field, CVL, and category mappings. Every proposal is checked against your actual schema before it reaches you, so you don't review mappings to fields that don't exist. Today it runs as a standalone tool alongside the connector, not an in-plugin screen — an in-CMS mapping UI is on the roadmap.
- **Built for DXP.** Runs as standard Optimizely scheduled jobs inside your site. No middleware, no extra hosting — works in dev, stage, and production out of the box.
- **Nothing silently fails.** Sync errors are reported per entity and per media item, not just "the job failed," and failed items retry without holding up the rest of the run.

## What it does today

- **Catalog sync, creates and updates.** New products, variants, and categories are created in Optimizely Commerce, and existing ones stay current as inriver changes — relations and attributes included.
- **Full media pipeline.** Images and documents sync into a configurable Optimizely assets folder, with content type handling per media type.
- **AI mapping assistant with a hallucination guard.** Proposed mappings are validated against your real inriver model and Optimizely content types before you see them. Delivered today as a companion tool/library you run at setup — not yet an in-plugin UI (that's on the roadmap).
- **Config validation at job start.** Required settings are checked for presence before a sync runs, so a missing setting fails fast instead of partway through a job.
- **Hash-based change detection.** Only entities and media that actually changed are written back to Commerce. A configuration fingerprint tracks alongside the hashes, so a changed mapping or setting is picked up automatically instead of silently reusing stale comparisons.
- **Visible, granular retry.** Errors are reported per entity and per media item, and failed items retry without blocking the rest of the run.
- **Any inriver language set.** Works regardless of how many languages your inriver channel uses, including a configurable language map to rename or drop languages between inriver and Optimizely.
- **Five-step onboarding.** From package install to a running sync in five steps (see [Installation](#installation)) — the database tables SmartBridge needs are created automatically, no manual schema work.

## Your data stays yours

SmartBridge is designed so that **your product data never leaves your infrastructure**:

- Sync runs entirely inside *your* Optimizely site, reading from *your* inriver tenant.
- AI features use **your own Azure OpenAI subscription** (your keys, your tenant, EU Data Zone supported). No product data ever flows through our servers.
- The mapping assistant sends only schema metadata — field names and types — to your AI endpoint, never product content.
- Prefer no AI involvement at all? Build your mapping configuration by hand; the connector doesn't require the assistant to run.

See the diagrams in [`diagrams/`](diagrams/) for the full picture.

## How it works

```
inriver PIM ──REST──▶ SmartBridge (inside your Optimizely site) ──▶ Commerce catalog + media
                              │
                              └╌╌▶ Your Azure OpenAI (mapping proposals, today)
```

1. **Set up** — enter your inriver API details and channel, and your Optimizely content type settings.
2. **Map** — run the companion AI mapping assistant for proposed field, CVL, and category mappings, or write your mapping configuration by hand. Either way, you decide what ships.
3. **Sync** — scheduled jobs inside your Optimizely site keep the catalog current, writing back only what hash-based change detection says actually changed.

## Requirements

- Optimizely CMS 12.22.1+ with Optimizely Commerce 14.44.1+ (.NET 8)
- inriver PIM (SaaS) with REST API access
- Optional: your own Azure OpenAI deployment, if you want AI-assisted mapping suggestions from the companion tool

## Installation

SmartBridge is distributed through the [Optimizely NuGet feed](https://nuget.optimizely.com) as `SmartBridge.Optimizely.InriverConnector`.

> First package upload to the feed is in progress — until it's live, [contact us](#support--contact) for early binaries.

```
dotnet add package SmartBridge.Optimizely.InriverConnector
```

1. Install the package (above).
2. Register it in your startup: `services.AddSmartBridge(_configuration);`
3. Add your inriver connection details to settings (API URL, credentials, channel).
4. Add your mapping configuration — write it by hand, or generate proposals with the companion AI mapping assistant (available on request during Early Access — email us and we'll send it).
5. Run the sync job from Optimizely's Scheduled Jobs admin. Required database tables are created automatically the first time it runs (if your site's SQL login lacks DDL rights, have your DBA run the idempotent script shipped in the package's `tools/` folder — also in [`onboarding/`](onboarding/) here).

## Roadmap to 1.0

- In-plugin admin UI, including a mapping review screen and a guided onboarding wizard
- Multi-owner media support
- Deletion propagation — removing entities/media in inriver removes them from the catalog
- Alt-text module — AI-generated, multi-language alt text for product images
- Commercial licensing and self-serve purchasing

## Support & contact

- **Issues & feature requests:** use this repository's issue tracker.
- **Everything else — licensing, demos, early access questions:** juan@avancedev.com

---

© 2026 Avance Ecommerce Solutions SL. SmartBridge is an independent product and is not affiliated with or endorsed by Optimizely or inriver.
</content>
