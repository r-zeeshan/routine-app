# Architecture Notes

## State Management — Riverpod

I used Riverpod for state management. The routine data lives in a single provider, and the current task index during the child flow is tracked separately with a StateProvider. This keeps the data layer clean — the overview screen and the task flow screen both read from the same source of truth without coupling to each other. As the app grows into parent mode and child mode, Riverpod makes it straightforward to scope state per mode without global singletons.

## Navigation — GoRouter

GoRouter handles routing with two defined paths: `/` for the routine overview and `/task-flow` for the step-by-step flow. The transition between them uses a custom `FadeTransition` at 300ms with an ease-in-out curve. GoRouter was chosen because it maps cleanly to the parent/child shell architecture planned for the full app — parent mode and child mode will each get their own navigation shell with PIN-gated switching between them.

## Theme System

All colors are centralized in a single `AppTheme` class with an `AppColors` data structure. Three palettes are defined — soft neutrals (active default), cool pastels, and earthy warm. Switching the active palette is a one-line change. No theme switcher UI is exposed in this demo, but the architecture is ready for it. Every widget references `AppTheme.colors` instead of hardcoded values.

## Project Structure

The codebase follows a feature-based structure: `models/` for data classes, `providers/` for Riverpod state, `theme/` for the centralized palette, `app/` for routing configuration, and `features/` with subdirectories per screen. This structure scales directly into the milestone plan — parent mode and child mode screens will each get their own feature directory without reorganizing existing code.

## Dependencies

Only two packages beyond Flutter: `flutter_riverpod` and `go_router`. Both are mature, well-maintained, and have minimal transitive dependencies. Fewer packages means fewer things that break on iOS updates and a smaller attack surface for a COPPA-friendly app.
