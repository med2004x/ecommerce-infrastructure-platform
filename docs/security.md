# Security

## Access Model

- Buyers and sellers use separate actor scopes with seller actions constrained by marketplace ownership.
- Finance operators and fraud analysts use elevated roles with explicit approval and audit requirements.
- Internal orchestration services authenticate with short-lived service identities.

## Data Protection

- Payment tokens and provider references are isolated from storefront read models.
- Seller payout artifacts and settlement files are encrypted at rest with controlled retention.
- Cross-border tax and payout reports are generated in dedicated reporting boundaries.

## Control Points

- Manual payout overrides require dual authorization and immutable audit trails.
- Reservation and payment events are schema-validated before affecting order orchestration.
- Fraud review outcomes can block capture or payout release without mutating the customer-facing order record directly.
