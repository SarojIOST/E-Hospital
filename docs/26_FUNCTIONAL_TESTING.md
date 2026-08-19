# Functional Testing — Local Database Mode

## Primary rule

Every functional test must be executable without a live backend.

## Database verification

Where appropriate, tests should verify:
- row created
- row updated
- relationship created
- status changed
- read/unread state changed
- entitlement changed
- cancellation persisted
- session persisted

## Critical examples

### Appointment
Patient selects slot
-> local booking transaction
-> appointment persisted
-> doctor appointment list updates
-> slot becomes unavailable

### Prescription
Doctor creates prescription
-> local prescription persisted
-> patient can view it
-> pharmacy can receive/share it according to role rules
-> delivery partner cannot access prescription content

### Delivery
Order assigned
-> partner sees request if Online
-> accept
-> status persisted
-> tracking state updates
-> cancel causes reassignment simulation

### Chat
Message sent
-> message persisted
-> unread state updates
-> recipient view reflects message
-> restart app
-> message remains

### Subscription
Plan selected
-> local payment simulation
-> entitlement persisted
-> restart
-> subscription remains available
