E-Hospital Antigravity Workflow

Mandatory lifecycle

Requirement
-> Manager Analysis
-> Figma Discovery Gate
-> SRS + Shared Figma URL Link Screen-by-Screen Review
-> Figma Screen/Flow/Component/State Inventory
-> Manager Review of Figma Discovery

<!-- Note: Export icons, images, and vectors from Figma to assets/ -->

-> Asset Export (Figma -> assets/) & AppAssets setup

<!-- Note: Centralize UI strings in AppStrings grouped by screen-title section mark comments -->

-> Screen-Wise String Centralization (AppStrings setup with section mark comments)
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

Figma Discovery Gate

Every UI implementation task MUST pass through the Figma Discovery Agent before Flutter UI implementation begins.

Required flow:

Manager
-> Figma Discovery Agent
-> Figma Access Verification
-> Screen/Flow/Component/State Inventory
-> Manager Review
-> Figma/UI Implementation Agent
-> Flutter Implementation
-> UI Testing
-> Visual Validation

Figma access verification

The Figma prototype links are configured for public viewing ("Anyone with the link can view").

The Figma Discovery Agent MUST attempt to open and inspect the actual prototype using the available browser/web capability.

For each role:

Patient:

URL: https://www.figma.com/proto/Lcs6tXtqFjgPVx21QnowDV/E-Hospital?page-id=57%3A2&node-id=70-110

Starting node: 70:110

Doctor:

URL: https://www.figma.com/proto/Lcs6tXtqFjgPVx21QnowDV/E-Hospital?page-id=287%3A633&node-id=287-634

Starting node: 287:634

Delivery Partner:

URL: https://www.figma.com/proto/Lcs6tXtqFjgPVx21QnowDV/E-Hospital?page-id=496%3A966&node-id=496-967

Starting node: 496:967

The agent MUST distinguish:

FIGMA_ACCESS_PASS — actual prototype/design content can be inspected.

FIGMA_PARTIAL_ACCESS — URL opens but required design/flow information cannot be fully inspected.

FIGMA_ACCESS_BLOCKED — prototype cannot be accessed or inspected.

A public URL alone is NOT proof that the prototype has been inspected.

Figma discovery requirements

Before UI implementation, the Figma Discovery Agent must record, where observable:

screen/frame name and node

screen-to-screen navigation

interactive elements

buttons and actions

forms and validation

dialogs

bottom sheets

tabs

transitions

loading state

empty state

error state

success state

selected/disabled state

reusable components

visual layout

typography

colors

spacing

assets/icons/images

The discovery output should be available to the Manager before the UI implementation agent starts.

Recommended discovery output:

docs/e-hospital/figma/figma-access-report.md
docs/e-hospital/figma/figma-screen-inventory.md
docs/e-hospital/figma/figma-flow-inventory.md
docs/e-hospital/figma/figma-component-inventory.md
docs/e-hospital/figma/figma-state-inventory.md
docs/e-hospital/figma/figma-design-token-inventory.md
docs/e-hospital/figma/figma-requirement-discrepancies.md

Figma implementation gate

The Figma/UI Implementation Agent MUST NOT begin until the required Figma discovery output is available.

If Figma Discovery reports FIGMA_ACCESS_BLOCKED or FIGMA_PARTIAL_ACCESS for information required by the task:

do not guess the UI

do not invent navigation

do not claim Figma compliance

do not mark the UI task complete

The Manager must mark the affected UI task as BLOCKED or request the missing Figma screenshots/exports/access.

Visual validation

After Flutter UI implementation:

Figma reference
-> Flutter screen
-> Visual comparison
-> Fix differences
-> UI tests
-> Final validation

A UI task is not complete until the relevant Figma flow and visual implementation have been validated, or a documented limitation has been approved by the Manager.

Gate rules

A failure sends work back to the responsible agent.

No PR if:

analyzer fails

required tests fail

critical UI/business requirement is missing

security issue exists

unauthorized data access exists

No merge if:

PR review has unresolved blocker/major issues

regression fails

Local database flow

Domain Entity
-> Table
-> DAO
-> Repository Interface
-> Local Repository
-> Use Case
-> State
-> UI

Backend migration later

Keep repository interfaces backend-independent so LocalRepository can later be replaced by Remote/HybridRepository.