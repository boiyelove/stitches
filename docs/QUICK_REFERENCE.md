# Legal Village - Quick Reference

## Project Status
- **Completion**: 15%
- **Stage**: Early prototype
- **Next Phase**: Riverpod setup + Audio player

## Essential Commands

```bash
# Install dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode for code generation
flutter pub run build_runner watch --delete-conflicting-outputs

# Run app
flutter run

# Run with specific device
flutter run -d <device-id>

# Analyze code
flutter analyze

# Run custom lints
flutter pub run custom_lint

# Run tests
flutter test

# Check outdated packages
flutter pub outdated

# Clean build
flutter clean && flutter pub get
```

## File Structure

```
legal_village/
├── lib/
│   ├── main.dart
│   ├── screens/          # 9 UI screens (static)
│   └── widgets/          # Shared widgets
├── docs/                 # All documentation
│   ├── README.md         # Documentation index
│   ├── SUMMARY.md        # Project overview
│   ├── EVALUATION.md     # Technical evaluation
│   ├── USER_JOURNEYS.md  # User flows
│   ├── TODO.md           # Implementation roadmap
│   └── IMPLEMENTATION_SUMMARY.md
├── pubspec.yaml          # Dependencies
└── analysis_options.yaml # Linting rules
```

## Key Dependencies

### Production
- flutter_riverpod: ^2.6.1
- riverpod_annotation: ^2.6.1
- just_audio: ^0.9.46
- audio_service: ^0.18.18
- freezed_annotation: ^2.4.4
- json_annotation: ^4.9.0

### Development
- build_runner: ^2.4.13
- riverpod_generator: ^2.6.2
- freezed: ^2.5.7
- json_serializable: ^6.8.0
- custom_lint: ^0.7.3
- riverpod_lint: ^2.6.4

## Documentation Quick Links

| Document | Purpose |
|----------|---------|
| [SUMMARY.md](./SUMMARY.md) | Project overview, status, tech stack |
| [EVALUATION.md](./EVALUATION.md) | Detailed technical analysis |
| [USER_JOURNEYS.md](./USER_JOURNEYS.md) | Complete user flows |
| [TODO.md](./TODO.md) | Implementation roadmap |
| [IMPLEMENTATION_SUMMARY.md](./IMPLEMENTATION_SUMMARY.md) | What's done, what's next |

## Current Screens

1. **WelcomeScreen** - Landing page
2. **SubmitCaseScreen** - Case submission form
3. **CaseConversationScreen** - Messaging UI
4. **CaseTrackingScreen** - Case details
5. **LawyerProfileScreen** - Profile view
6. **LawyerDashboardScreen** - Case management
7. **ClientCaseListScreen** - Client cases
8. **CaseTransferRequestScreen** - Transfer UI
9. **BottomNavigation** - App navigation

## What Works
- Navigation between screens
- File picker
- Form inputs
- Basic UI interactions

## What Doesn't Work
- State management (not implemented)
- Audio player (not implemented)
- Data persistence (not implemented)
- API calls (not implemented)
- Authentication (not implemented)
- Real messaging (not implemented)
- Document upload (not implemented)

## Critical Missing Features

### 1. State Management
**Status**: Not started
**Priority**: Critical
**Effort**: 40 hours

### 2. Audio Player
**Status**: Not started
**Priority**: Critical
**Effort**: 60 hours

### 3. Authentication
**Status**: Not started
**Priority**: High
**Effort**: 30 hours

### 4. Data Layer
**Status**: Not started
**Priority**: Critical
**Effort**: 40 hours

## Implementation Phases

### Phase 1: Foundation (Week 1)
- Riverpod setup
- Data models
- Authentication
- API client

### Phase 2: Audio Player (Week 2)
- just_audio integration
- Queue system
- Player UI
- Background playback

### Phase 3: Core Features (Weeks 3-4)
- Case management
- Messaging
- Documents
- Notifications

### Phase 4: Polish (Weeks 5-6)
- Testing
- Error handling
- Performance
- Documentation

## Code Standards

### Linting Rules
- Single quotes required
- Const constructors preferred
- Trailing commas required
- No dynamic calls
- No emojis anywhere

### Commit Format
```
<type>(<scope>): <description>

Examples:
feat(auth): add user login functionality
fix(api): resolve payment processing error
docs(readme): update installation instructions
```

### Testing Required
- Test before committing
- Verify in browser when applicable
- Run all relevant tests

## Common Issues

### Dependency Conflicts
```bash
# If you get dependency conflicts
flutter pub upgrade
flutter pub get
```

### Code Generation Issues
```bash
# Clean and regenerate
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Linting Errors
```bash
# Check what's wrong
flutter analyze

# Run custom lints
flutter pub run custom_lint
```

## Development Workflow

1. **Start Feature**
   - Check TODO.md for next task
   - Create feature branch
   - Set up models and providers

2. **Implement**
   - Write minimal code
   - Follow linting rules
   - Add tests alongside

3. **Test**
   - Run unit tests
   - Test in browser if applicable
   - Verify functionality

4. **Commit**
   - Use conventional commits
   - No emojis
   - Reference task number

5. **Document**
   - Update relevant docs
   - Add inline comments
   - Update README if needed

## Useful Snippets

### Create Riverpod Provider
```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'my_provider.g.dart';

@riverpod
class MyNotifier extends _$MyNotifier {
  @override
  MyState build() {
    return MyState();
  }
}
```

### Create Freezed Model
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_model.freezed.dart';
part 'my_model.g.dart';

@freezed
class MyModel with _$MyModel {
  const factory MyModel({
    required String id,
    required String name,
  }) = _MyModel;
  
  factory MyModel.fromJson(Map<String, dynamic> json) =>
      _$MyModelFromJson(json);
}
```

### Consumer Widget
```dart
class MyScreen extends ConsumerWidget {
  const MyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(myProvider);
    
    return Scaffold(
      body: Text(state.value),
    );
  }
}
```

## Timeline

- **Week 1**: Foundation setup
- **Week 2**: Audio player
- **Weeks 3-4**: Core features
- **Weeks 5-6**: Advanced features
- **Weeks 7-8**: Testing & polish
- **Weeks 9-10**: Production prep

**Total**: 10 weeks to production

## Contact & Resources

- **Project Path**: `/Users/boiyelove/Documents/Development/p-stitches/legal_village`
- **Flutter Docs**: https://docs.flutter.dev
- **Riverpod Docs**: https://riverpod.dev
- **just_audio Docs**: https://pub.dev/packages/just_audio

## Quick Checks

### Is everything set up?
```bash
flutter doctor
flutter pub get
flutter analyze
```

### Ready to start coding?
- [ ] Dependencies installed
- [ ] Linting configured
- [ ] Documentation reviewed
- [ ] TODO.md understood
- [ ] Development environment ready

### Before committing
- [ ] Tests pass
- [ ] Linting passes
- [ ] Functionality verified
- [ ] Documentation updated
- [ ] Conventional commit message

---

**Last Updated**: January 31, 2026
