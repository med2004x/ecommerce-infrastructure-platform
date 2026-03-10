# Data Model

## Core Entities

- `sellers`: merchant accounts and settlement configuration.
- `products`: canonical product metadata and seller ownership.
- `seller_skus`: seller-specific pricing, fulfillment settings, and listing state.
- `inventory_snapshots`: current on-hand and reserved quantities.
- `inventory_reservations`: short-lived holds created during checkout orchestration.
- `orders`: customer-facing purchase records.
- `order_lines`: per-seller and per-SKU order breakdown.
- `payment_intents`: authorization, capture, and refund state.
- `shipments`: split fulfillment units linked to order lines.
- `ledger_entries`: marketplace financial events.
- `payout_runs`: seller payout batches and reconciliation state.

## Indexing Strategy

- Composite indexes on `(seller_id, sku_code)` and `(order_id, seller_id)`.
- Partial indexes for active inventory reservations and unsettled payment intents.
- Search projections keyed by product availability and category path.

## Relationship Notes

Orders may span multiple sellers, but payout and fulfillment are calculated at seller scope. The ledger remains the canonical source for settlement math rather than deriving financial balances from order tables.
