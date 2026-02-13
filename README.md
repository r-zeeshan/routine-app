# Routine App — Demo Task

A two-screen Flutter demo showing a calm, low-stim routine flow for kids.

## What This Demo Shows

**Screen 1 — Routine Overview**
- Morning routine with 4 tasks (Brush Teeth, Get Dressed, Eat Breakfast, Pack Backpack)
- Each task shows its micro-step count
- "Start Routine" button begins the flow

**Screen 2 — Task Flow**
- Tasks presented one at a time with a centered card
- Gentle 300ms fade transitions between tasks
- Progress dots track position
- "Finish" on the last task returns to the overview

## Tech Stack

| Layer | Choice | Why |
|-------|--------|-----|
| Framework | Flutter | Cross-platform, iOS-first |
| State | Riverpod | Clean separation between parent/child mode state |
| Navigation | GoRouter | Shell-based routing ready for parent/child modes |
| Storage | Local-first (Hive planned) | Not included in demo scope |

## Project Structure

```
lib/
├── main.dart                  # App entry point
├── app/router.dart            # Route definitions + fade transition
├── models/routine.dart        # Routine, Task, MicroStep
├── providers/routine_provider.dart  # Sample data + task state
├── theme/app_theme.dart       # 3 color palettes, centralized
└── features/
    ├── routine_overview/      # Screen 1
    └── task_flow/             # Screen 2
```

## Theme

Three color palettes are defined and ready to swap with a single line change:

- **Soft Neutrals** (active) — off-white, warm grays, muted sage accents
- **Cool Pastels** — lavender tones, soft sky blue accents
- **Earthy Warm** — cream background, terracotta accents

## Running Locally

```bash
flutter pub get
flutter run
```

Requires Flutter 3.x and an iOS simulator or connected device.

## Architecture Decisions

See [ARCHITECTURE.md](ARCHITECTURE.md) for detailed notes on state management, navigation, theme system, and project structure choices.
