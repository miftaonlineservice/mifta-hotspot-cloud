
# MIFTA HOTSPOT CLOUD Security Guide

## Project Status

This project is currently an MVP starter scaffold.
It is not ready for production ISP or reseller use.

## Admin Authentication

- Use secure password hashing.
- Never store plain-text passwords.
- Protect admin and reseller APIs.
- Use secure session tokens.

## Tenant Isolation

- Every ISP and reseller must have a tenant ID.
- Users must only access their own tenant data.
- Validate tenant permissions on every API request.

## Router Security

- Use HTTPS for cloud communication.
- Generate unique credentials for every router.
- Never expose router passwords or API secrets.
- Use secure router enrollment.

## Voucher Security

- Generate unique voucher credentials.
- Avoid storing plain-text voucher passwords.
- Prevent unauthorized voucher reuse.
- Track voucher expiration and sessions.

## Cloud Security

- Store secrets in Cloudflare Secrets.
- Do not commit private keys or tokens to GitHub.
- Validate all incoming API requests.
- Apply rate limiting and request validation.

## Production Checklist

- [ ] Admin authentication implemented
- [ ] Tenant isolation tested
- [ ] Router enrollment secured
- [ ] Voucher authentication implemented
- [ ] Database access protected
- [ ] HTTPS enabled
- [ ] Error logging enabled
- [ ] Backup and recovery tested
- [ ] Production security review completed
