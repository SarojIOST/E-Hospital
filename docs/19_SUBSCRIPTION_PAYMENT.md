# Subscription and Payment — Local Database Mode

## Current mode

Subscription and payment functionality is local-only for development.

No real payment transaction should be performed.

## Local tables/data

Store:
- plans
- prices
- billing period
- selected plan
- subscription status
- start date
- renewal date
- entitlement
- payment transaction simulation
- cancellation state

## Local payment service

Create:

```text
PaymentService
  startPayment()
  cancelPayment()
  restorePurchases()
  getEntitlement()
```

Current:
LocalPaymentService

Future:
StoreKit/Google Play/backend implementation.

## Simulated states

- processing
- success
- failed
- cancelled
- pending
- restored

## Important

The local entitlement is for development/demo only.

Do not represent local entitlement as production store validation.

## Subscription scheduling

Persist local schedule selections and test:
- weekly day
- monthly dates
- 29/30/31
- February
- leap year
- upfront billing messaging
- out-of-stock behavior
- pause/skip/cancel where required
- RTL
