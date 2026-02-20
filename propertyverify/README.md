# PropertyVerify

A Flutter mobile application for property verification services. This app allows users to request various property verification services, track their progress, and view detailed reports.

## Features

### Core Screens
- **Welcome Screen**: App introduction and entry point
- **User Dashboard**: User profile and account management
- **Select Service**: Browse and select property verification services
- **Enter Property Details**: Input property information for verification
- **Cart Review**: Review selected services and pricing
- **Payment Summary**: Payment details and confirmation
- **Service Status Tracker**: Track verification progress
- **Verification Report**: View detailed verification results
- **Service Request History**: Browse past verification requests
- **Past Request Details**: Detailed view of completed requests
- **Review & Confirm Details**: Confirm service information
- **Cart Review Expanded**: Detailed cart view with document previews
- **Review Service Details**: Review and edit service specifications

### Key Features
- Modern Material Design 3 UI
- Responsive design for mobile devices
- Navigation between screens with proper state management
- Form validation and user input handling
- Document upload and preview functionality
- Progress tracking for verification services
- Payment processing interface
- Service history and reporting

## Technical Stack

- **Framework**: Flutter 3.x
- **Language**: Dart
- **Architecture**: Widget-based architecture with proper separation of concerns
- **State Management**: StatefulWidget for local state
- **Navigation**: Navigator 2.0 with MaterialPageRoute
- **UI Components**: Material Design 3 components

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/                  # All screen widgets
│   ├── welcome_screen.dart
│   ├── user_dashboard_screen.dart
│   ├── select_service_screen.dart
│   ├── enter_property_details_screen.dart
│   ├── cart_review_screen.dart
│   ├── cart_review_expanded_screen.dart
│   ├── payment_summary_screen.dart
│   ├── service_status_tracker_screen.dart
│   ├── verification_report_screen.dart
│   ├── service_request_history_screen.dart
│   ├── past_request_details_screen.dart
│   ├── review_confirm_details_screen.dart
│   └── review_service_details_screen.dart
├── widgets/                  # Reusable widgets
│   └── bottom_navigation.dart
└── models/                   # Data models (for future expansion)
```

## Getting Started

### Prerequisites
- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- Android Studio / VS Code with Flutter extensions
- iOS development tools (for iOS deployment)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd propertyverify
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Building for Production

#### Android
```bash
flutter build apk --release
```

#### iOS
```bash
flutter build ios --release
```

## App Flow

1. **Welcome Screen** → User sees app introduction
2. **User Dashboard** → Access profile and services
3. **Select Service** → Choose verification service
4. **Enter Property Details** → Input property information
5. **Cart Review** → Review selected services
6. **Payment Summary** → Confirm payment details
7. **Service Status Tracker** → Monitor progress
8. **Verification Report** → View results

## Color Scheme

The app uses a green-themed color palette:
- Primary Green: `#38E07B`
- Dark Green: `#122118`
- Medium Green: `#1B3124`
- Light Green: `#E8F2EC`
- Text Green: `#51946C`
- Background: `#F8FBFA`

## Testing

Run tests with:
```bash
flutter test
```

## Code Quality

The project maintains high code quality with:
- Flutter analyze with zero issues
- Proper widget composition
- Consistent naming conventions
- Comprehensive error handling
- Responsive design principles

## Future Enhancements

- Backend API integration
- Real-time notifications
- Document scanning with camera
- Offline mode support
- Multi-language support
- Advanced filtering and search
- Push notifications
- Biometric authentication

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run `flutter analyze` to ensure code quality
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Organization

**Package Name**: `com.boiyelove.propertyverify`
**Organization**: Boiyelove International

---

Built with ❤️ using Flutter
