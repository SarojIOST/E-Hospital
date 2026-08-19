# Local Database Schema

This is the recommended starting schema. Adapt exact columns to the approved SRS/Figma/API contracts.

## Core tables

### users
- id
- role
- firstName
- lastName
- email
- phone
- passwordHash/testCredentialReference
- profileImagePath
- status
- createdAt
- updatedAt

### patient_profiles
- id
- userId
- insuranceCompany
- insuranceId
- dateOfBirth
- gender
- addressId

### doctor_profiles
- id
- userId
- specialization
- experienceYears
- licenseNumber
- licenseProofPath
- clinicName
- clinicAddress
- city
- state
- pinCode
- verificationStatus
- availabilityStatus

### delivery_profiles
- id
- userId
- availabilityStatus
- currentLatitude
- currentLongitude

### addresses
- id
- userId
- label
- address
- latitude
- longitude
- isDefault

### appointments
- id
- patientId
- doctorId
- date
- startTime
- endTime
- status
- reason
- createdAt
- updatedAt

### doctor_availability
- id
- doctorId
- date
- slot
- status

### blocked_slots
- id
- doctorId
- date
- slot

### consultations
- id
- appointmentId
- patientId
- doctorId
- status
- startedAt
- endedAt

### prescriptions
- id
- patientId
- doctorId
- diagnosis
- title
- date
- status
- pharmacyId nullable
- createdAt

### prescription_items
- id
- prescriptionId
- medicineName
- composition
- dosage
- frequency
- intakeInstruction

### medical_notes
- id
- patientId
- doctorId
- title
- condition
- content
- createdAt

### medical_reports
- id
- patientId
- doctorId
- title
- description
- filePath
- createdAt

### chat_conversations
- id
- createdAt
- updatedAt

### chat_participants
- id
- conversationId
- userId

### chat_messages
- id
- conversationId
- senderId
- text
- attachmentPath
- createdAt
- readAt

### pharmacies
- id
- name
- rating
- phone
- address
- latitude
- longitude
- openStatus
- workingHours

### laboratories
- id
- name
- rating
- phone
- address
- latitude
- longitude
- availability

### prescriptions_shared
- id
- prescriptionId
- pharmacyId
- sharedAt
- status

### orders
- id
- patientId
- pharmacyId
- deliveryPartnerId nullable
- status
- priority
- eta
- createdAt
- updatedAt

### order_items
- id
- orderId
- medicineName
- quantity

### delivery_tracking
- id
- orderId
- latitude
- longitude
- eta
- status
- recordedAt

### ambulance_requests
- id
- patientId
- emergencyId
- pickupAddress
- latitude
- longitude
- status
- eta
- createdAt
- updatedAt

### notifications
- id
- userId
- role
- type
- title
- body
- targetRoute
- targetId
- isRead
- createdAt

### subscription_plans
- id
- name
- price
- billingPeriod
- features
- isPopular
- isActive

### subscriptions
- id
- userId
- planId
- status
- startDate
- renewalDate
- cancelledAt
- entitlement

### payment_transactions
- id
- userId
- subscriptionId nullable
- amount
- status
- transactionReference
- createdAt

## Common fields

Where useful:
- id
- createdAt
- updatedAt

For future synchronization:
- remoteId nullable
- syncStatus
- deletedAt nullable

## Database design rules

- Use foreign keys for relationships.
- Add indexes for userId, doctorId, patientId, status and timestamps where queries require them.
- Use transactions for operations that must succeed together.
- Keep sensitive fields minimal.
- Do not store real production credentials.
- Keep file paths/metadata in SQLite rather than large binary blobs unless there is a documented reason.
