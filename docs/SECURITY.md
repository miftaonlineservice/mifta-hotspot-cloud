
# MIFTA HOTSPOT CLOUD

## Security & Deployment Guide

MIFTA HOTSPOT CLOUD is a cloud and local hotspot management platform for ISPs and resellers.

## Project Security

- Use HTTPS for all cloud connections.
- Never store plain-text admin passwords.
- Never publish private API keys or router credentials.
- Keep Cloudflare secrets inside Worker Secrets.
- Validate all incoming API requests.

## Admin & Reseller Security

- Admin and reseller accounts must use secure authentication.
- Restrict access based on user roles.
- Every ISP must have its own tenant ID.
- Users must only access their own tenant data.
- Protect dashboard and management APIs.

## Router Security

- Every router must have a unique device identity.
- Use secure router enrollment.
- Protect router communication with HTTPS.
- Do not expose router login credentials.
- Reject unauthorized router requests.

## Voucher Security

- Generate unique voucher usernames.
- Store sensitive credentials securely.
- Track voucher expiration.
- Prevent unauthorized voucher reuse.
- Maintain session and usage records.

## Database Security

- Use Cloudflare D1 securely.
- Validate all database inputs.
- Use parameterized SQL queries.
- Restrict database access through authenticated APIs.
- Keep regular backups.

## Production Checklist

- [ ] Admin login implemented
- [ ] Password hashing implemented
- [ ] Tenant isolation verified
- [ ] Router enrollment secured
- [ ] Voucher system implemented
- [ ] Reseller management implemented
- [ ] HTTPS configured
- [ ] API rate limiting enabled
- [ ] Database backup tested
- [ ] Production security testing completed

## Important

This repository is currently an MVP scaffold.

It must not be used for production customer management until all required authentication, authorization, router control, voucher management, and security features have been implemented and tested.
