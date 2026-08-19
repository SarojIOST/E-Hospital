# Pull Request Process

## Required flow

Feature branch
-> format
-> analyze/lint
-> tests
-> git diff review
-> commit
-> push
-> PR
-> automated checks
-> code review
-> QA
-> merge

## PR must contain

- summary
- task/issue
- implementation details
- screenshots for UI changes
- tests executed
- known limitations
- breaking changes if any

## Reviewer order

1. Build/compile
2. Lint/analyzer
3. Architecture
4. Business rules
5. API integration
6. Security
7. UI/Figma
8. Tests
9. Performance
10. Regression

## Block merge when

- build fails
- analyzer fails
- critical lint fails
- tests fail
- security issue exists
- unauthorized role access exists
- required UI differs materially from approved Figma
- critical requirements are missing

## Review severity

BLOCKER:
Security, data exposure, crash, broken core flow.

MAJOR:
Functional defect, architecture violation, serious UI issue.

MINOR:
Maintainability or non-critical visual issue.

NIT:
Optional style improvement.
