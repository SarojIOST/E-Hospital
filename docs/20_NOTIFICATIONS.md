# Notifications — Local Database Mode

## Current mode

No FCM/APNs dependency is required to demonstrate notification functionality.

## Local notification table

Store:
- id
- userId
- role
- type
- title
- body
- timestamp
- read
- targetRoute
- targetId

## Simulation

Generate notifications from local business events:
- appointment created
- appointment accepted
- message received
- delivery status changed
- consultation request
- system update

## Deep links

Tapping a local notification must navigate through the same central router used by future push notifications.

Authorization must still be checked.
