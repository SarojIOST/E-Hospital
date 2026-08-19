# Medical Records and Prescription

## Patient data

Potentially displayed:
- profile
- allergies
- medications
- previous records
- prescriptions
- reports
- consultation notes

## Doctor access

Doctor may access records associated with their patient relationship and authorized workflow.

## Prescription

Fields:
- doctor
- specialization
- diagnosis/title
- date
- medicines
- composition/dosage
- frequency
- intake instructions

## Rules

- Only verified doctors create/share.
- Prescription can be shared with one pharmacy at a time.
- Patient sees after doctor shares.
- Pharmacy sees assigned prescriptions only.
- Delivery partner never sees prescription content.

## Files

Securely handle:
- license proofs
- prescriptions
- reports
- invoices where applicable

Do not expose storage URLs unnecessarily. Prefer short-lived authorized access where supported by backend.
