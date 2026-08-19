# Architecture Decision Records

Record important decisions that affect future agents.

## ADR-001 - One Flutter application

Decision:
Patient, Doctor and Delivery Partner are implemented in one Flutter mobile application.

Reason:
The SRS defines one Flutter application with role-based access/navigation.

## ADR-002 - Feature-first Clean Architecture

Decision:
Use feature-first Clean Architecture with presentation/domain/data separation.

Reason:
Allows multiple agents to work without coupling UI directly to APIs.

## ADR-003 - Central API client

Decision:
All REST calls go through the shared API layer.

Reason:
Centralized authentication, errors, logging, retry and timeout behavior.

## ADR-004 - Central RBAC

Decision:
Role authorization is centralized and enforced at routing and feature boundaries.

Reason:
Healthcare data must not be exposed across roles.

Add future ADRs using:
- Context
- Decision
- Alternatives
- Consequences
