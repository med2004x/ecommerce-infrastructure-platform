# ADR-003: Actor Separation Between Buyers, Sellers, And Marketplace Operations

## Status
Accepted

## Context

Buyers, sellers, fraud analysts, and finance operators interact with different surfaces and should not share one permission model.

## Decision

Use actor-specific identity and authorization policies with marketplace-scoped audit logs for privileged financial operations.

## Consequences

This tightens control over sensitive flows, but increases complexity around support tooling and cross-role impersonation safeguards.
