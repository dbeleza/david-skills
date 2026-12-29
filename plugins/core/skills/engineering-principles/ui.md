# UI

## Component catalogue

The **catalogue** is the single place to see every component, colour, font, spacing value, icon and animation in the project.

| Platform | Catalogue |
|---|---|
| Web | Storybook |
| iOS / macOS | A catalogue app target built from SwiftUI views, each with Previews |
| Android | A catalogue app module built from composables, each with Previews |

Use the project's existing catalogue if it has one. Otherwise set one up before building the first component.

## Building a component

1. Look in the catalogue. Reuse a component, or extend one with a variant, before creating another.
2. Build it from design tokens only.
3. Add it to the catalogue in every state it supports: default, loading, empty, error, disabled, long text, light and dark.
4. Cover it with snapshot or interaction tests.

Done when every state can be seen in the catalogue and every value comes from a token.

## Design tokens

Colours, fonts, spacing, radii, shadows and animation durations and curves live in one token source. Name tokens by role (`textPrimary`, `spacingMedium`), not by appearance (`darkGrey`, `sixteen`).

## User-facing text

All visible text, accessibility labels included, goes through the platform's localisation system from day one, even with a single language. Use its plural and formatting support for counts, dates and currency.

## Accessibility

Part of the component, not a later pass:

- Label and role for screen readers
- Text that scales with the user's settings
- WCAG AA contrast
- Touch targets of at least 44pt (iOS) or 48dp (Android)
- Full keyboard operation on web and desktop
- Reduced-motion alternative for every animation
