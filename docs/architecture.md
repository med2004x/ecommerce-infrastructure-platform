# Architecture

## Primary Services

- `Catalog Service`: product schema validation, seller catalog ingestion, and canonical product storage.
- `Inventory Service`: stock updates, reservation holds, and seller-level inventory visibility.
- `Order Service`: customer checkout acceptance and order state management.
- `Order Orchestrator`: distributed workflow handling reservation fan-out, payment coordination, and compensation.
- `Payment Service`: payment intent creation, capture, refund, and fraud screening.
- `Fulfillment Service`: shipment creation, split-package state, and delivery confirmation.
- `Ledger and Payout Service`: seller balance tracking, fees, reserve holds, and payout execution.
- `Storefront Read Model`: asynchronous projection for browse and search traffic.

## Data Planes

- Transactional plane: PostgreSQL schemas owned per domain.
- Event plane: Kafka topics for catalog, inventory, order, payment, fulfillment, and payout events.
- Search plane: OpenSearch projections for product discovery.

## Isolation Strategy

Seller payouts and payment settlement stay in a financial boundary. Inventory reservation is isolated from catalog management so schema churn from sellers does not affect checkout-critical paths.
