# Appointment and Scheduling

## Patient

- select doctor
- select date
- view available/unavailable slots
- confirm
- success
- cancellation

## Doctor

- view appointments
- filter
- start consultation
- block dates
- block time slots

## Slot rules

- blocked slots cannot be booked
- booked slots cannot be blocked
- schedule changes must sync in real time
- unavailable states must be visually clear

## States

Appointment:
- requested
- accepted
- scheduled
- in progress
- completed
- cancelled

Use exact backend states if supplied; do not invent alternate states without agreement.

## Concurrency

The client must not assume a slot is still available after the availability screen. Booking API response is authoritative.

If booking fails because the slot was taken:
- show clear message
- refresh availability
- let patient choose another slot
