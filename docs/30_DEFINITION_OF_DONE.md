# Definition of Done — Local Database Phase

A feature is DONE only when:

## Data
- [ ] local Drift tables defined
- [ ] DAO implemented
- [ ] repository interface implemented
- [ ] local repository implemented
- [ ] migrations considered
- [ ] realistic seed data added

## Functionality
- [ ] works with no internet
- [ ] state persists after app restart
- [ ] business rules implemented
- [ ] role restrictions implemented

## UI
- [ ] Figma shared URL link reviewed and matched 1-to-1 for each and every screen <!-- Note: Check each screen against Figma before build -->
- [ ] All assets exported from Figma and registered in `AppAssets` <!-- Note: Export icons/images to assets/ -->
- [ ] All UI strings defined in `AppStrings` organized under screen-title section header mark comments (no hardcoded string literals) <!-- Note: Group AppStrings by screen section comments -->
- [ ] Reusable UI components extracted in `lib/shared/presentation/widgets/`
- [ ] loading
- [ ] empty
- [ ] error
- [ ] disabled
- [ ] selected
- [ ] responsive

## Testing
- [ ] unit tests
- [ ] repository/database tests
- [ ] UI tests
- [ ] functional tests
- [ ] regression tests

## Quality
- [ ] dart format
- [ ] flutter analyze
- [ ] tests pass
- [ ] no debug bypass in production configuration

## Future readiness
- [ ] no UI-to-database coupling
- [ ] no API assumptions embedded in presentation
- [ ] repository can later be replaced by remote implementation
