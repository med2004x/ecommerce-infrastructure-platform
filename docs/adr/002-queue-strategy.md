# ADR-002: Kafka For Order Orchestration And Projection Events

## Status
Accepted

## Context

The marketplace must coordinate reservations, payment state changes, fulfillment updates, and read-model projections across multiple seller domains.

## Decision

Use Kafka as the durable event bus for orchestration signals and downstream projections.

## Consequences

This supports replay and decoupling, but demands strict event contracts and idempotent consumers across financial and inventory services.
