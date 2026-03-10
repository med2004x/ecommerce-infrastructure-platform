# System Design

## Order Lifecycle

The order service accepts carts and persists the customer-facing order record quickly. The orchestrator then requests inventory reservations from each seller involved, creates a payment intent, and either confirms the order or runs compensating releases if reservations fail.

## Reservation Strategy

Reservations are short-lived holds keyed by seller SKU and order line. If fulfillment cannot proceed, the orchestrator releases held stock through compensating events instead of relying on long database transactions across sellers.

## Payment and Payout Strategy

Customer payment capture is independent from seller payout release. Captured funds land in a marketplace ledger first; seller payouts are scheduled later based on shipment confirmation, refund risk windows, and fee deductions.

## Read Model Strategy

Catalog and inventory changes publish projection events to build storefront search documents. This keeps browse traffic off the transactional order path.

## Alternatives Considered

- A single synchronous checkout transaction spanning orders, inventory, and payments was rejected because it would not survive seller fan-out.
- Immediate seller payout on payment capture was rejected because refunds and delivery disputes need a reserve window.
