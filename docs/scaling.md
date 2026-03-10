# Scaling

## Traffic Model

- 10 million product listings
- 100,000 checkouts per hour during promotional peaks
- 500,000 inventory updates per minute across sellers
- 50,000 payout entries per day

## Horizontal Strategy

- Partition order orchestration by order id.
- Partition inventory by seller and SKU shard.
- Scale read model builders and search ingestion independently from checkout.

## Vertical Strategy

- Financial ledger databases scale vertically first because reconciliation queries need predictable IO.
- OpenSearch and projection workers scale horizontally for browse traffic.

## Known Limits

- Flash-sale inventory contention can overwhelm reservation services if hold windows are too long.
- Payout reconciliation becomes the slowest path when payment processors delay final settlement files.
- Cross-border tax and currency handling can multiply payout ledger complexity.
