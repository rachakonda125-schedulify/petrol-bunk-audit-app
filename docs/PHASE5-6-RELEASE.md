# Schedulify Phase 5 and Phase 6 Release Candidate Notes

This document records the implemented architecture, honest limits, and the remaining manual acceptance cycle. It is not a production-readiness claim.

## Backend architecture

The Flutter application remains local-first with Drift/SQLite so the existing Chrome Owner, outlet and nozzle data stay on the original origin.

A versioned Dart API lives in `backend/`:

- `GET /api/v1/health`
- `POST /api/v1/payments/orders` with `Idempotency-Key`
- `POST /api/v1/payments/verify` with Razorpay HMAC-SHA256
- `POST /api/v1/payments/webhook` with webhook HMAC

Secrets are read from environment variables only:

- `RAZORPAY_KEY_ID`
- `RAZORPAY_KEY_SECRET`
- `RAZORPAY_WEBHOOK_SECRET`
- `RAZORPAY_MODE=sandbox|live`

Live keys must never be committed. Live settlement to the Schedulify Private Limited HDFC current account requires authorized Razorpay and bank configuration.

## Multi-tenant isolation

Outlet-scoped repositories already reject cross-outlet reads and writes. Payment verification also rejects an Owner activating another outlet's order. Super Admin accounts live in `admin_accounts` and cannot be created from an Owner session.

## Subscriptions

GST-inclusive prices:

- Monthly ₹500
- Quarterly ₹1,425
- Half-yearly ₹2,700
- Yearly ₹5,000

Seven-day trial, day 5/6/7 reminders, downloadable trial report, read-only expiry, and reactivation after verified payment are implemented. Historical data is preserved.

## GST

GST rate and classification remain `PENDING_CA`. Invoices record taxable value, GST amount, total, payment reference and PDF contents without inventing a confirmed tax rule.

## Capacity estimates

These are planning estimates from the stated business assumptions, not measured production results.

Assumptions: 700 outlets initially, 5,000 later, 5 employees, 100 records/outlet/day, 10–25 MB documents/outlet/day, 20% concurrent users.

| Item | 700 outlets | 5,000 outlets |
| --- | --- | --- |
| Daily records | 70,000 | 500,000 |
| Concurrent users | ~700 | ~5,000 |
| Document storage / day | 7–17.5 GB | 50–125 GB |
| Document storage / year | 2.6–6.4 TB | 18–46 TB |

Database row storage for operational records is expected to stay far smaller than document storage. Exact cloud cost is not stated because no provider account or measured bill exists.

## Load testing

`tool/load_test.dart` can exercise 100 / 500 / 1,000 / 5,000 / 10,000 health checks. Live capacity is unverified until the script is run against staging.

## Backup policy

Implemented: backup log, checksum verification, failed-backup status.

Documented but not live-operated:

- Every 6 hours
- Daily retention 30 days
- Monthly retention 12 months
- Encrypted off-site storage
- Quarterly restoration test
- RPO 6 hours / RTO 12 hours

RPO and RTO are not claimed as achieved.

## Deployment checklist

1. Provision staging and production databases.
2. Set secrets outside source control.
3. Run schema migrations on a copy first.
4. Enable HTTPS and the production domain.
5. Schedule backups and restoration tests.
6. Keep Razorpay in sandbox until live approval.
7. Do not publish to Play Store or App Store without authorization.

## Android

Release signing is still the debug key. Application ID is still `com.example.petrol_bunk_audit_app`. Play Store publication is blocked on signing, listing, and privacy disclosures.

## iOS

iOS has not been built or tested in this cycle. Remaining work: Apple Developer account, signing, Info.plist review, and device testing.

## Legal

Privacy policy, terms, subscription terms, refund policy, support contact, company information, GST invoice compliance and retention policy still require authorized legal documents. None are fabricated here.

## Manual acceptance plan

Do not recreate the existing Owner or outlet.

1. Chrome on the original origin `http://localhost:51232`
2. Confirm Owner login, existing outlet, 8 nozzles, dashboards
3. Confirm schema migrates to 9 without data loss
4. Confirm trial banner, subscription screen, reports
5. Android debug/release install and the same operational workflow

## Proposed Git checkpoint

Wait for explicit user approval before commit or push.
