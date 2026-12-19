
# MIFTA HOTSPOT CLOUD - Worker API

Cloudflare Worker backend for MIFTA HOTSPOT CLOUD.

## Current API

### Health Check

GET /api/health

Returns API status and application name.

## Database

Cloudflare D1 is used for data storage.

Database schema:
- tenants
- admins
- resellers
- routers
- packages
- vouchers
- sessions

## Deployment

1. Create a Cloudflare Worker.
2. Configure the Worker entry point.
3. Create a Cloudflare D1 database.
4. Execute schema.sql in the D1 Console.
5. Configure the D1 binding as DB.
6. Deploy the Worker.

## Development Status

This is an MVP scaffold.

Admin authentication, reseller management, router enrollment,
voucher generation, session management and secure production
deployment still need to be implemented and tested.
