# E-Hospital Flutter AI Development Documentation

This folder is the implementation playbook for the E-Hospital Flutter mobile application.

## Source of truth

1. Approved E-Hospital SRS v2.0-Final
2. Approved Figma UI/UX
3. Agreed feature list
4. These implementation documents
5. Backend/API contracts supplied by the backend team

The SRS explicitly states that the SRS and approved UI/UX together define the complete functional and experience scope.

## Product

One Flutter mobile application serves:
- Patient
- Doctor
- Delivery Partner

Backend:
- Node.js REST API
- Real-time communication
- Third-party integrations

Admin panel is a separate React application and is not implemented inside this Flutter project.

## Core implementation principle

Do not create three separate Flutter applications. Use one codebase with role-based authentication, navigation, authorization, and feature modules.

## Quality gate

No feature is complete until:
- Figma/UI checked
- Requirements implemented
- Loading/empty/error states handled
- Role authorization verified
- lint/analyzer passes
- formatting passes
- unit/widget/integration tests appropriate to the feature pass
- UI test cases pass
- functional test cases pass
- PR is reviewed
- regression impact is checked

## Documents

- 01_PROJECT_REQUIREMENTS.md
- 02_ARCHITECTURE.md
- 03_PROJECT_STRUCTURE.md
- 04_AGENT_SYSTEM.md
- 05_AGENT_ROLES.md
- 06_FIGMA_UI_RULES.md
- 07_CODING_STANDARDS.md
- 08_STATE_MANAGEMENT.md
- 09_NAVIGATION_RBAC.md
- 10_API_REPOSITORY.md
- 11_AUTHENTICATION.md
- 12_PATIENT_REQUIREMENTS.md
- 13_DOCTOR_REQUIREMENTS.md
- 14_DELIVERY_REQUIREMENTS.md
- 15_REALTIME_CHAT_VIDEO.md
- 16_MAPS_LOCATION.md
- 17_MEDICAL_RECORDS.md
- 18_APPOINTMENTS.md
- 19_SUBSCRIPTION_PAYMENT.md
- 20_NOTIFICATIONS.md
- 21_SECURITY_PRIVACY.md
- 22_GIT_BRANCHING.md
- 23_PR_PROCESS.md
- 24_LINT_STATIC_ANALYSIS.md
- 25_UI_TESTING.md
- 26_FUNCTIONAL_TESTING.md
- 27_TEST_CASE_TEMPLATE.md
- 28_PERFORMANCE.md
- 29_CI_CD_RELEASE.md
- 30_DEFINITION_OF_DONE.md
- 31_TASK_TEMPLATE.md
- 32_PR_TEMPLATE.md
- 33_CHANGELOG.md
- 34_DECISIONS.md
