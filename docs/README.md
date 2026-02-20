# Legal Village Documentation

This directory contains comprehensive documentation for the Legal Village project.

## Documents

### [SUMMARY.md](./SUMMARY.md)
Quick overview of the project including:
- Current status and completion percentage
- Technology stack
- What's working and what's not
- Next steps and timeline
- Development commands

### [EVALUATION.md](./EVALUATION.md)
Detailed technical evaluation including:
- Feature-by-feature analysis
- Interactivity assessment
- Code quality issues
- Architecture problems
- Feature completeness matrix
- Critical issues and recommendations

### [USER_JOURNEYS.md](./USER_JOURNEYS.md)
Complete end-to-end user flows including:
- Client journey (onboarding, case submission, communication)
- Lawyer journey (registration, case management, transfers)
- Audio player integration
- Document management
- Notifications and alerts
- Search and discovery

### [TODO.md](./TODO.md)
Complete implementation roadmap with:
- 10 phases of development
- Detailed task breakdown
- Priority ordering
- Technical debt items
- Dependencies list
- Estimated timeline

## Quick Start

1. Read [SUMMARY.md](./SUMMARY.md) for project overview
2. Review [EVALUATION.md](./EVALUATION.md) to understand current state
3. Check [USER_JOURNEYS.md](./USER_JOURNEYS.md) for feature requirements
4. Follow [TODO.md](./TODO.md) for implementation plan

## Key Findings

### Current State
- 15% complete (UI mockups done, functionality minimal)
- No state management
- No audio player
- No data persistence
- No API integration

### Critical Priorities
1. Implement Riverpod state management
2. Build audio player with queue system
3. Create authentication flow
4. Set up data layer
5. Integrate API client

### Timeline
- MVP: 4 weeks
- Full features: 8 weeks
- Production ready: 10-12 weeks

## Development Workflow

```bash
# Install dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Run linting
flutter analyze
flutter pub run custom_lint
```

## Architecture Overview

### Planned Structure
```
lib/
├── core/
│   ├── providers/
│   ├── services/
│   └── utils/
├── features/
│   ├── auth/
│   ├── cases/
│   ├── messaging/
│   ├── audio_player/
│   └── documents/
├── models/
├── repositories/
└── widgets/
```

### State Management
- Riverpod for global state
- Freezed for immutable models
- Code generation for providers

### Audio Player
- just_audio for playback
- audio_service for background
- Queue management system
- Playlist persistence

## Contributing

When implementing features:
1. Follow the TODO.md roadmap
2. Implement tests alongside features
3. Update documentation as you go
4. Follow the code standards in steering files
5. Use conventional commits (no emojis)

## Notes

- All emojis removed per code standards
- Static type linting enabled
- Riverpod lint configured
- Trailing commas required
- Testing required before commits
