# Implementation Roadmap — Local Database First

## Phase 0
- inspect existing Flutter project
- lock Flutter/Dart version
- configure lint
- configure Git
- add local database dependency
- create database module
- create migration strategy

## Phase 1
- Drift database
- tables
- DAOs
- seed framework
- reset database for development
- repository interfaces
- local repositories
- dependency injection

## Phase 2
Authentication:
- local users
- local OTP
- role selection
- session
- registration

## Phase 3
Patient:
- dashboard
- doctors
- consultation request
- appointment
- chat
- ambulance
- pharmacy
- delivery

## Phase 4
Doctor:
- registration
- approval simulation
- dashboard
- patients
- appointments
- prescription
- notes
- reports
- pharmacy/labs

## Phase 5
Delivery:
- online/offline
- orders
- acceptance
- navigation simulation
- cancellation
- completion

## Phase 6
Advanced:
- local chat/realtime simulation
- video state simulator
- notifications
- subscription/payment simulation
- local maps/location simulation

## Phase 7
Quality:
- UI tests
- functional tests
- database tests
- role-security tests
- performance tests

## Phase 8
Future backend preparation:
- implement remote data sources
- add sync strategy if required
- migrate repository implementations
- retain local cache where appropriate
- remove development-only simulations
