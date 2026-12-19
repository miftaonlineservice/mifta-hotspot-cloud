# MIFTA HOTSPOT CLOUD — MVP Starter

This is a development scaffold, not a production-ready hotspot system.

## MVP architecture
- `web/`: responsive starter admin panel (static HTML/CSS/JS)
- `worker/`: Cloudflare Worker API starter
- `worker/schema.sql`: Cloudflare D1 database schema
- `router/`: OpenWrt agent prototype that checks in with the cloud API
- `docs/`: build roadmap and security notes

## Important
Do not deploy this as a production customer hotspot without completing authentication,
authorization, rate limits, secure router enrollment, voucher validation, session
accounting, and testing. The router script is a connectivity prototype only.

## Getting started
1. Create a Cloudflare Worker and D1 database.
2. Apply `worker/schema.sql` to D1.
3. Configure Worker environment variables/secrets as described in `worker/README.md`.
4. Deploy the Worker.
5. Set the API URL in `router/agent.conf`.
6. Open `web/index.html` locally to preview the dashboard shell.

## Roadmap
Phase 1: Admin panel + ISP/router registry + D1 schema + API skeleton
Phase 2: Secure router enrollment and heartbeat
Phase 3: Voucher generation and package rules
Phase 4: Captive portal integration with openNDS
Phase 5: Online session tracking and usage accounting
Phase 6: Reseller wallets, sales ledger, and multi-tenant permissions
Phase 7: Local-first mode, sync conflict handling, mobile PWA
Phase 8: Production security review and pilot rollout
