# Git Workflow

## Protected branches

Recommended:
- main
- develop/staging if the project uses it

Do not commit directly to protected branches.

## Branches

feature/EH-123-short-name
bugfix/EH-123-short-name
hotfix/EH-123-short-name
refactor/EH-123-short-name
test/EH-123-short-name
chore/EH-123-short-name

## Before coding

git checkout main
git pull
git checkout -b feature/EH-123-short-name

Use the project's actual integration branch where applicable.

## Before commit

git status
git diff
dart format .
flutter analyze
flutter test

## Commit

Use conventional style:
feat:
fix:
refactor:
test:
ui:
docs:
chore:

Example:
feat: add patient doctor list

## Push

Push only the feature branch.

## Conflict resolution

Do not blindly choose ours/theirs.

Inspect:
- business logic
- UI
- architecture
- API changes

Run tests after resolution.
