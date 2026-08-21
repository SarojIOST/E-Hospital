# Source Review Summary

The supplied admin package is a Claude Code-oriented web frontend guide. Its strongest reusable concepts are:
- source-of-truth discipline
- Figma extraction before implementation
- tokenized design system
- feature-based architecture
- small implementation tasks
- automated testing
- accessibility
- security/PHI awareness
- conventional review gates

The admin package itself is not a Flutter architecture and should not be copied literally. In particular, its Next.js routes, React components, Tailwind classes, TanStack Query hooks, Playwright-only structure, and TypeScript-specific rules are web-specific.

This setup translates those principles to Flutter 3.24.5 and BLoC/Cubit while preserving the intent.

The three E-Hospital mockup documents define role-based functional flows for Patient, Doctor, and Delivery Partner. The implementation should use those documents for behavior and Figma MCP for visual details.

Asset/font extraction cannot be completed from the supplied documents alone. The actual Figma file must be accessible through the connected Figma MCP, and export/download capability must be available for each asset/font. The setup therefore includes a mandatory extraction workflow rather than pretending those files were already downloaded.


## Git / PR review translated from Admin-MD-Claude

The admin package was reviewed in full, including `.claude/commit-message/SKILL.md`, `.claude/pr-review/SKILL.md`, documentation skill, main project guidance, prompts, task prompts, and MCP configuration. The Flutter setup preserves its Conventional Commit, one-logical-change, no-PHI, no-AI-attribution, preflight, architecture, Figma, accessibility, API/security, and testing review intent. Web-only checks such as Next.js build, TypeScript, Tailwind, Playwright, and React Atomic Design were translated to Flutter equivalents rather than copied literally.

## Shared onboarding decision

All three supplied role documents define the same initial sequence: Splash -> Welcome -> User Type Selection -> Login/Registration. The User Type screen offers Patient, Doctor, and Delivery Partner and branches into role-based authentication/registration. Therefore the Flutter architecture uses one shared auth/onboarding feature and role-specific modules after the authentication boundary.
