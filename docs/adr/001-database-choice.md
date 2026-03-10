# ADR-001: PostgreSQL For Transactional Order And Ledger Domains

## Status
Accepted

## Context

Orders, reservations, payment intents, and seller payouts all require transactional consistency and auditable history.

## Decision

Use PostgreSQL as the primary transactional store for domain-owned schemas, with asynchronous projections for search and storefront reads.

## Consequences

This provides reliable consistency and relational integrity, but requires careful partitioning and read-model offloading as product and order volume grows.
