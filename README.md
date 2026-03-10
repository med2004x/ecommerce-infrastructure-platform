# Ecommerce Infrastructure Platform

Ecommerce Infrastructure Platform is a case study for a multi-vendor marketplace backend covering catalog ingestion, inventory reservation, order orchestration, payment intent flow, and seller payout processing. The design treats marketplace coordination as a distributed system problem rather than a single storefront application.

## Problem Statement

Multi-vendor commerce platforms often fail when inventory, payments, and seller settlement are treated as synchronous side effects of checkout. Oversells, split-shipment complexity, and payout reconciliation all compound as seller count grows. This architecture solves that by separating customer-facing order acceptance from downstream reservation, fulfillment, and payout workflows, while preserving transactional visibility through an event-driven backbone.

## Architecture

See [`docs/diagrams/system-overview.mmd`](docs/diagrams/system-overview.mmd).

## Documentation Index

- [`docs/architecture.md`](docs/architecture.md)
- [`docs/system-design.md`](docs/system-design.md)
- [`docs/data-model.md`](docs/data-model.md)
- [`docs/scaling.md`](docs/scaling.md)
- [`docs/operations.md`](docs/operations.md)
- [`docs/security.md`](docs/security.md)
- Diagram pack in [`docs/diagrams/`](docs/diagrams/)

## Key Design Decisions

- Orders are accepted before full fulfillment fan-out, with reservation and orchestration handling downstream consistency.
- Catalog writes and inventory writes are decoupled so seller onboarding spikes do not destabilize checkout.
- Payment intent state is modeled independently from order state to support partial captures, split settlement, and delayed seller payout.
- Seller payouts are ledger-driven and occur only after fulfillment and refund windows satisfy marketplace policy.
- Read models for storefront queries are generated asynchronously from canonical services instead of overloading the transactional store.

## Tech Stack

- Service layer: Go `1.25` and Kotlin `2.x`
- Operational storage: PostgreSQL `16`
- Search and browse index: OpenSearch `2.x`
- Event backbone: Kafka `3.7`
- Cache and ephemeral locking: Redis `7`
- Ledger archive and reconciliation artifacts: object storage

## How It Works

Seller catalog updates flow through a catalog ingestion boundary that validates product shape and publishes normalized events to build storefront read models. At checkout, an order service accepts the cart and opens an orchestration workflow that reserves inventory per seller, creates payment intents, and coordinates fulfillment states. If all required reservations succeed, the payment domain captures funds and emits ledger entries. Payout workflows later release seller balances according to delivery confirmation, refund windows, and fee policy.

## Scalability Model

Browse traffic scales from asynchronous read models and search indexes, while checkout orchestration scales through partitioned workflow processing. The main bottleneck is cross-seller order coordination, especially during flash-sale inventory contention. The platform therefore prioritizes short reservation holds and event-driven compensation over long synchronous transactions.

## Running Locally

This repository is documentation-only and describes a production architecture rather than a runnable implementation.

## Configuration

Primary configuration domains described in the docs:

- Seller onboarding and catalog validation policy
- Reservation hold durations and compensation rules
- Payment processor routing, fraud thresholds, and retry windows
- Payout delay policy, fee schedule, and reconciliation windows

## API Reference or CLI Usage

Representative platform surfaces:

- `POST /catalog/imports`
- `POST /orders`
- `POST /orders/{order_id}/reservations/retry`
- `POST /payouts/runs`

## Tests

No runnable tests are included because this repository is a case study. Validation is based on consistency across docs, diagrams, ADRs, and schema definitions.

## License

MIT
