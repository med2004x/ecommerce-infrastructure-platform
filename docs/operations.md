# Operations

## SLO Targets

- Product projection freshness: p95 under 60 seconds
- Checkout acceptance latency: p95 under 500 ms
- Reservation completion latency: p95 under 2 seconds per seller fan-out
- Payout reconciliation completeness: 99.9 percent by next-day close

## Operational Controls

- Reservation hold duration is configurable by seller risk tier and event type.
- Payment capture and refund processors are isolated with circuit breakers and dead-letter handling.
- Seller payout runs require reconciliation against ledger and fulfillment completion snapshots.
- Search projections can lag temporarily without blocking transactional checkout paths.

## Runbooks

### Oversell Incident

Freeze reservation retries for the affected seller or SKU shard, rebuild availability from transactional snapshots, and backfill customer remediation actions before reopening sales.

### Payment Provider Degradation

Fail over to secondary processor routing where allowed, keep orders in accepted-but-awaiting-capture state, and replay pending payment intents after provider recovery.

### Payout Reconciliation Drift

Pause the payout batch, compare ledger aggregates with processor settlement exports, correct missing or duplicated entries, then rerun net payout calculation.
