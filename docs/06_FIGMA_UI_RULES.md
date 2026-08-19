# Figma to Flutter Rules

## Source

Approved Figma is the primary UI reference.

## Required checks

For each screen verify:
- dimensions
- spacing
- typography
- font weight
- color
- corner radius
- border
- shadow
- icons
- images
- component states
- selected/unselected states
- disabled states
- scrolling
- bottom sheets
- dialogs
- navigation
- keyboard behavior

## Responsive behavior

Validate:
- small iPhone
- large iPhone
- iPad/tablet
- Android phone

Do not blindly copy absolute pixel positions. Preserve the visual relationship while using responsive Flutter constraints.

## Reusable components

Extract repeated:
- buttons
- text fields
- cards
- app bars
- chips
- tabs
- radio/checkbox controls
- bottom sheets
- empty states
- error states

## UI state completeness

Every interactive component should define:
- default
- pressed
- focused
- disabled
- loading
- selected
- error where relevant

## Attached subscription UI

Subscription screen includes:
- Choose Your Subscription Plan
- Monthly/Yearly toggle
- Basic
- Standard
- Premium
- Family
- Standard marked Most Popular
- plan selection indicator
- plan CTA
- certified doctors/security information
- Continue
- Skip for now

Do not replace the approved visual design with a generic subscription screen.

## Common Reusable Components Standard
The UI/Design agent must create common reusable components in  for widgets used across screens (e.g. , , , , , , , ).
