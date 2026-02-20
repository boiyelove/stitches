# Auctioneer - Live Auction Mobile App

A complete Flutter mobile application for live auctions with real-time bidding, user authentication, payment processing, and comprehensive auction management.

## Features

### Authentication & User Management
- User registration and login
- Password recovery
- Profile management with photo upload
- Settings (notifications, privacy, security)
- Secure token-based authentication
- Auto-login functionality

### Auction Management
- Browse live auctions with real-time countdown
- Category filtering (All, Electronics, Collectibles, Fashion, Art, Sports)
- Advanced search with debouncing
- Search history tracking
- Sort by: ending soon, newly listed, price, most bids
- Price range filtering
- Pull-to-refresh functionality

### Bidding System
- Place bids with validation
- Minimum bid increment ($100)
- Bid confirmation dialog
- Real-time bid updates
- Bid history tracking
- Winning/outbid status indicators

### Listing & Selling
- Create auction listings
- Multiple image upload with drag-and-drop reordering
- Image preview and deletion
- Set starting bid and duration
- Category selection
- Edit and delete auctions
- Track your active listings

### Notifications & Engagement
- Real-time notifications
- Outbid alerts
- Auction ending reminders
- Unread notification badges
- Mark as read/unread
- Swipe to delete
- Watchlist functionality
- Bookmark favorite auctions

### Payment & Orders
- Secure payment processing
- Card payment form with validation
- Order management
- Order history
- Payment confirmation
- Order success screen

### UI/UX Polish
- Loading states with shimmer effects
- Error handling with retry
- Empty states with helpful actions
- Smooth page transitions
- Responsive design
- Material Design components
- Custom color scheme

## Technical Stack

### Framework & Language
- Flutter 3.x
- Dart 3.x
- Material Design

### State Management
- Riverpod (flutter_riverpod)
- Code generation (riverpod_generator)

### Key Dependencies
- dio - HTTP client
- shared_preferences - Local storage
- image_picker - Image selection
- cached_network_image - Image caching
- intl - Internationalization
- uuid - Unique ID generation

### Architecture
- Clean architecture
- Provider pattern with Riverpod
- Service layer separation
- Model-View-ViewModel pattern
- Immutable state management

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/                      # Data models
│   ├── user.dart
│   ├── auction.dart
│   ├── bid.dart
│   ├── category.dart
│   ├── notification.dart
│   └── order.dart
├── providers/                   # Riverpod state management
│   ├── auction_provider.dart
│   ├── user_provider.dart
│   ├── bid_provider.dart
│   ├── search_provider.dart
│   ├── filter_provider.dart
│   ├── notification_provider.dart
│   ├── watchlist_provider.dart
│   └── order_provider.dart
├── services/                    # Business logic
│   ├── api_service.dart
│   ├── auth_storage.dart
│   ├── auction_service.dart
│   ├── user_service.dart
│   ├── bid_service.dart
│   └── image_upload_service.dart
├── screens/                     # UI screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── home_screen.dart
│   ├── auction_detail_screen.dart
│   ├── list_item_screen.dart
│   ├── my_auctions_screen.dart
│   ├── search_screen.dart
│   ├── profile_screen.dart
│   ├── notifications_screen.dart
│   ├── watchlist_screen.dart
│   ├── payment_screen.dart
│   └── order_success_screen.dart
├── widgets/                     # Reusable components
│   ├── bottom_navigation.dart
│   ├── countdown_timer.dart
│   ├── error_display.dart
│   ├── empty_state.dart
│   └── loading_shimmer.dart
└── utils/                       # Utilities
    └── mock_data.dart

test/                            # Test files
├── models_test.dart
├── services_test.dart
├── widgets_test.dart
└── countdown_timer_test.dart

docs/                            # Documentation
├── phase1-summary.md
├── phase2-summary.md
├── phase3-summary.md
├── phase4-summary.md
├── phase5-summary.md
├── phase6-summary.md
├── phase7-summary.md
├── phase8-summary.md
├── phase9-summary.md
└── deployment.md
```

## Design System

### Color Palette
- Primary: #E92932 (Red)
- Background: #FCF8F8 (Light Pink)
- Text: #1B0E0E (Dark Brown)
- Secondary: #994D51 (Muted Red)
- Surface: #F3E7E8 (Light Gray)

### Typography
- Font Family: Plus Jakarta Sans
- Material Design text styles

## Getting Started

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Android Studio / VS Code
- iOS Simulator / Android Emulator
- Git

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd auctioneer
```

2. Install dependencies
```bash
flutter pub get
```

3. Generate Riverpod code
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Run the app
```bash
flutter run
```

### Running Tests
```bash
flutter test
```

### Code Analysis
```bash
flutter analyze
```

## Building

### Debug Build
```bash
flutter build apk --debug
```

### Release Build
```bash
flutter build apk --release
```

### iOS Build
```bash
flutter build ios --release
```

## Development

### Code Quality Standards
- Strict linting rules enabled
- Zero analyzer errors policy
- Comprehensive test coverage
- Clean code principles
- Proper error handling

### State Management
- All state uses Riverpod
- Code generation for providers
- Immutable state with copyWith
- Proper state lifecycle management

### Testing
- Unit tests for models and services
- Widget tests for UI components
- 20+ tests with 100% pass rate
- Mocked dependencies

## Features by Phase

### Phase 1: Foundation
- Project setup
- Data models
- State management
- Services layer

### Phase 2: Authentication
- Login/Register screens
- Password recovery
- Profile management
- Settings screens

### Phase 3: Core Auctions
- Home screen
- Auction listing
- Countdown timers
- Bidding system

### Phase 4: Listing
- Create auctions
- Image management
- Edit/Delete auctions
- My auctions screen

### Phase 5: Search
- Search functionality
- Search history
- Advanced filtering
- Sort options

### Phase 6: Notifications
- Notification system
- Watchlist
- Unread badges
- Swipe actions

### Phase 7: Payments
- Payment processing
- Order management
- Payment forms
- Order confirmation

### Phase 8: Polish
- Loading states
- Error handling
- Empty states
- Animations

### Phase 9: Testing
- Unit tests
- Widget tests
- Bug fixes
- Code quality

### Phase 10: Deployment
- Documentation
- Configuration
- Release build
- Deployment guide

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and analyzer
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Contact

For questions or support, please contact the development team.

## Acknowledgments

Built with Flutter and Riverpod for state management.

