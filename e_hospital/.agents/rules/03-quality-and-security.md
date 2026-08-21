---
description: E-Hospital Flutter quality, testing, and healthcare-data safety rules
activation: always_on
---

# Quality and Security

## Code quality
- `flutter analyze` must be clean for changed code.
- Format changed Dart files with `dart format`.
- Avoid `dynamic`, `Object?` without narrowing, and unnecessary casts.
- No dead code.
- No debug prints in production code.
- No hardcoded credentials, API keys, tokens, or secrets.

## Testing
For each non-trivial feature:
- Cubit unit tests for important state transitions.
- Widget tests for important UI behavior.
- Integration tests for critical end-to-end flows where practical.

Critical flows include:
- login/OTP
- registration
- appointment booking
- consultation
- prescription sharing
- chat
- pharmacy
- medication delivery
- delivery acceptance/cancellation
- ambulance request

## Accessibility
- Respect system text scaling.
- Provide semantic labels for meaningful icons/images.
- Interactive controls must have usable touch targets.
- Keyboard behavior must be checked for forms.
- Maintain sufficient contrast according to the actual design.

## Healthcare data
Treat patient/doctor/order/consultation information as sensitive.
- Never log real patient data.
- Never commit real medical records or credentials.
- Use fake test data only.
- Avoid screenshots containing real PHI in repository artifacts.
