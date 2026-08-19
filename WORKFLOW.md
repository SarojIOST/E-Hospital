# E-Hospital Antigravity Workflow

## Mandatory lifecycle

Requirement
-> Manager Analysis
-> SRS + Figma Review
-> Task Breakdown
-> Dependency Check
-> Database/Domain
-> Flutter Implementation
-> Local Functionality
-> Self Review
-> Format/Lint
-> Unit/Database Tests
-> UI Tests
-> Functional QA
-> Independent Code Review
-> Git Commit
-> Git Push
-> PR
-> PR Review
-> Regression
-> Manager Acceptance

## Gate rules

A failure sends work back to the responsible agent.

No PR if:
- analyzer fails
- required tests fail
- critical UI/business requirement is missing
- security issue exists
- unauthorized data access exists

No merge if:
- PR review has unresolved blocker/major issues
- regression fails

## Local database flow

Domain Entity
-> Table
-> DAO
-> Repository Interface
-> Local Repository
-> Use Case
-> State
-> UI

## Backend migration later

Keep repository interfaces backend-independent so LocalRepository can later be replaced by Remote/HybridRepository.
