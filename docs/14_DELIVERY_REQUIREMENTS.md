# Delivery Partner Requirements

## Registration
Implement approved delivery-partner registration fields and validation.

## Availability
Partner has:
- Online
- Offline

Only Online partners receive delivery requests.

## Dashboard
Delivery card includes:
- order ID
- pharmacy
- distance
- customer
- ETA
- medicine count
- priority
- status
- accept
- reject
- view details

## Order details

Allowed:
- order ID
- order status
- customer name
- delivery address
- limited non-sensitive metadata

Not allowed:
- prescription details
- medical information

## Navigation
- current location
- destination
- route
- live location
- dynamic ETA
- order bottom sheet
- expand/collapse details

## Cancellation
Reasons include:
- pharmacy closed
- vehicle issue
- unable to reach pharmacy
- personal emergency
- other

Other requires custom reason.

Actions:
- keep delivery
- confirm cancellation

Cancellation reason is mandatory.

Cancelled order is reassigned.

## Completion
Delivery is complete only after partner confirms handover.
