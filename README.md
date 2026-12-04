# SmartBridge

**The free, AI-assisted inriver PIM → Optimizely Commerce connector.**

SmartBridge syncs product data and media from inriver PIM into Optimizely Commerce Connect. It runs inside your site, with guided field mapping, configurable conversions and previews before you sync. AI can suggest connections based on your actual inriver model and Optimizely content types.

[Product](https://getsmartbridge.com/en/product/) · [Free for every shop](https://getsmartbridge.com/en/pricing/) · [Get your free key](https://getsmartbridge.com/en/portal/free-key/) · [Installation guide](https://getsmartbridge.com/en/guides/inriver-optimizely-integration/) · [Field mapping and conversions](https://getsmartbridge.com/en/guides/field-mapping/) · [Images and documents](https://getsmartbridge.com/en/guides/inriver-media-sync/) · [Svenska guider](https://getsmartbridge.com/sv/guides/)

---

## Why SmartBridge

SmartBridge helps you configure supported catalog mappings through the Optimizely admin interface. Check compatible fields, set conversion rules and preview examples from inriver before applying your mapping. Your developer installs the packages; the guided screens then help you manage the connection.

- **Everything except price and stock.** Products, variants, category structure, relations, attributes, and media — images and documents included — flow from your inriver channel into your Optimizely Commerce catalog, with both new records and updates to existing ones handled automatically.
- **Runs inside your own site.** Standard Optimizely scheduled jobs, no middleware, no extra hosting — works in dev, stage, and on your live shop out of the box.
- **AI-assisted field mapping, checked before you see it.** A guided setup screen inside the CMS reads your inriver model and your Optimizely content types and fills in a first pass of field mapping automatically, using your own Azure OpenAI. Every suggestion is checked against your actual schema, so you're never fixing a mapping to a field that doesn't exist.
- **Nothing silently fails.** Sync errors are reported per entity and per media item, not just "the job failed," and failed items retry automatically without holding up the rest of the run.

## What it does

- **Catalog and media sync, creates and updates.** New products, variants, and categories are created in Optimizely Commerce, and existing ones stay current as inriver changes — relations, attributes, and the full media set (images and documents) included.
- **Five-step guided setup, inside the CMS.** Add SmartBridge to your CMS top menu and it walks you through connecting inriver, connecting your own Azure OpenAI, choosing what to sync, connecting fields, and running your first sync — each step checked for real, not just an instruction to trust it worked.
- **A drag-or-pick field editor.** Review AI suggestions, drag a source field onto a compatible destination, or pick a field from a list. Configure number, date, yes/no, list and text conversions and preview sample values without entering product IDs.
- **A Home screen that tells you what's happening.** Sync status, tracked entity and media counts, a needs-attention list for anything retrying, recent job runs, and a "sync now" button that runs the job in the background.
- **Checks before anything is written.** A run starts by checking the field mapping. A destination connected twice, or an incompatible connection without a supported conversion, stops the run with an explanation. Conversion failures are reported for the affected record before its catalog write.
- **Delta sync with retry.** Hash-based change detection means only what actually changed is written back to Commerce; items that fail are listed on Home with the reason and retried automatically on every run until they clear.
- **Any inriver language set.** Works regardless of how many languages your inriver channel uses, including a configurable language map to match, rename, or drop languages between inriver and Optimizely.
- **Offline license check.** A license key is bound to your live shop hostnames and an end date, and checked entirely inside the plugin — see [Licensing](#licensing) below.

## Your data stays yours

SmartBridge is designed so that **your product data never leaves your infrastructure**:

- Sync runs entirely inside *your* Optimizely site, reading from *your* inriver tenant.
- AI-assisted mapping uses **your own Azure OpenAI subscription** (your keys, your resource). No product data ever flows through our servers.
- The mapping assistant sends only schema metadata — field names and types — to your AI endpoint, never product content.
- The license key is checked entirely inside the plugin; nothing about it is sent anywhere.
- Prefer no AI involvement at all? Build your field mapping by hand from the same screen; the connector doesn't require the assistant to run.

See the diagrams in [`diagrams/`](diagrams/) for the full picture.

## How it works

```
inriver PIM ──REST──▶ SmartBridge (inside your Optimizely site) ──▶ Commerce catalog + media
                              │
                              └╌╌▶ Your Azure OpenAI (field mapping)
```

1. **Connect** — enter your inriver API details and your Azure OpenAI details on the SmartBridge setup screen; each is checked before you move on.
2. **Map** — review the AI suggestions or map by hand. Configure conversions where needed, preview sample results and choose **Use for sync**.
3. **Sync** — a scheduled job inside your Optimizely site keeps the catalog current, writing back only what hash-based change detection says actually changed.

## Requirements

- Optimizely CMS 12.22.1+ with Optimizely Commerce 14.44.1+ (.NET 8)
- inriver PIM (SaaS) with REST API access
- Your own Azure OpenAI deployment, for AI-assisted field mapping (optional — you can map by hand instead)

## Installation

SmartBridge is distributed through the [Optimizely NuGet feed](https://nuget.optimizely.com).

```
dotnet add package SmartBridge.Optimizely.Ui
```

This installs the full connector — sync engine and the in-CMS setup, field editor, and Home screen together (the package depends on the headless connector, so one install pulls in both). If you'd rather run headless with a hand-written mapping file and no admin UI, install `SmartBridge.Optimizely.InriverConnector` alone instead.

1. Install the package above.
2. Register the services in your startup:
   ```csharp
   services.AddSmartBridge(_configuration);
   services.AddSmartBridgeUi();
   ```
3. Open your CMS, go to the top menu, and choose **SmartBridge**.
4. Follow the five-step guided setup — inriver, Azure OpenAI, what to sync, field mapping, first sync. Required database tables are created automatically the first time the job runs (if your site's SQL login lacks DDL rights, have your DBA run the idempotent script shipped in the package's `tools/` folder — also in [`onboarding/`](onboarding/) here).

Full instructions, including the headless/hand-written-mapping path, ship as `PACKAGE.md` and `ONBOARDING.md` inside the package itself.

## Licensing

SmartBridge is free for every shop — all features and updates, no payment. A free license key tells us who uses SmartBridge, so we can support you and tell you about updates.

Development and demo hostnames need no key at all — `localhost`, IP addresses, `*.local`, DXP platform hostnames, and Azure App Service hostnames. A live shop hostname starts a 60-day period at the first sync; after that, your free key keeps it running, and test and staging sites on your own domain share your shop's key. Get your free key at [https://getsmartbridge.com/en/portal/free-key/](https://getsmartbridge.com/en/portal/free-key/): enter your company and live shop hostnames and the key is ready at once. It is valid for 12 months and renews for free.

See [why SmartBridge is free](https://getsmartbridge.com/en/pricing/) and the [license terms](https://getsmartbridge.com/en/license/).

## Not in 1.0

- Price and inventory sync
- Alt-text enrichment for product images
- Deletion propagation (removing entries in Commerce when the source is deleted in inriver)

## Support & contact

- **Issues & feature requests:** use this repository's issue tracker.
- **Everything else — licensing, demos, questions:** [contact@getsmartbridge.com](mailto:contact@getsmartbridge.com)

---

© 2026 Avance Ecommerce Solutions SL. SmartBridge is an independent product and is not affiliated with or endorsed by Optimizely or inriver.
