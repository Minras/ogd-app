# Dating Mobile App

A modern Flutter dating application with swipe-based matching, real-time chat, and profile management.

## Features

- **User Authentication**: Register and login functionality
- **Profile Management**: Create and edit profiles with photos and interests
- **Smart Filtering**: Filter potential matches by age, distance, gender, and interests
- **Swipe Interface**: Tinder-like card swiping for discovering profiles
- **Matching System**: Mutual likes create matches
- **Real-time Chat**: Chat with your matches
- **Photo Upload**: Add multiple photos to your profile

## Tech Stack

### Frontend (Mobile)
- **Flutter** (iOS & Android)
- **Provider** for state management
- **go_router** for navigation
- **http/dio** for API communication
- **flutter_card_swiper** for swipe UI
- **image_picker** for photo uploads
- **shared_preferences** & **flutter_secure_storage** for local data

### Backend (To Be Implemented)
- **FastAPI** (REST + WebSockets)
- **PostgreSQL** (Database)
- **Redis** (Caching + Real-time features)

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── core/
│   ├── config/
│   │   ├── app_router.dart           # Navigation routes
│   │   └── app_theme.dart            # App theme configuration
│   ├── models/
│   │   ├── user_model.dart           # User data model
│   │   ├── profile_model.dart        # Profile data model
│   │   ├── match_model.dart          # Match data model
│   │   ├── message_model.dart        # Message data model
│   │   └── filters_model.dart        # Filters data model
│   └── services/
│       ├── api_service.dart          # Backend API communication
│       └── storage_service.dart      # Local storage management
├── features/
│   ├── auth/
│   │   ├── providers/
│   │   │   └── auth_provider.dart    # Authentication state management
│   │   └── screens/
│   │       ├── splash_screen.dart    # Splash screen
│   │       ├── login_screen.dart     # Login screen
│   │       └── register_screen.dart  # Registration screen
│   ├── profile/
│   │   ├── providers/
│   │   │   └── profile_provider.dart # Profile state management
│   │   └── screens/
│   │       ├── profile_setup_screen.dart  # Profile creation
│   │       ├── profile_edit_screen.dart   # Profile editing
│   │       └── profile_detail_screen.dart # Profile details
│   ├── matching/
│   │   ├── providers/
│   │   │   └── matching_provider.dart # Matching state management
│   │   ├── screens/
│   │   │   ├── home_screen.dart      # Home screen
│   │   │   ├── swipe_screen.dart     # Swipe/discover screen
│   │   │   ├── matches_screen.dart   # Matches list
│   │   │   └── filters_screen.dart   # Filter settings
│   │   └── widgets/
│   │       └── profile_card.dart     # Profile card widget
│   └── chat/
│       ├── providers/
│       │   └── chat_provider.dart    # Chat state management
│       ├── screens/
│       │   ├── chat_list_screen.dart # Chat list
│       │   └── chat_screen.dart      # Individual chat
│       └── widgets/
│           └── message_bubble.dart   # Message bubble widget
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- iOS Simulator / Android Emulator or physical device
- Backend API (see Backend Setup section)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ogd-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Backend URL**

   Update the API base URL in `lib/core/services/api_service.dart`:
   ```dart
   static const String baseUrl = 'http://your-backend-url/api';
   ```

4. **Create asset folders**
   ```bash
   mkdir -p assets/images assets/icons assets/fonts
   ```

5. **Run the app**
   ```bash
   # For iOS
   flutter run -d ios

   # For Android
   flutter run -d android
   ```

## Backend Setup

The app expects a backend API with the following endpoints:

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Profile
- `POST /api/profiles` - Create profile
- `PUT /api/profiles/:id` - Update profile
- `GET /api/profiles/:userId` - Get profile
- `POST /api/photos/upload` - Upload photo

### Matching
- `GET /api/matching/discover` - Get profiles to swipe
- `POST /api/matching/swipe` - Record swipe action
- `GET /api/matching/matches` - Get user matches

### Chat
- `GET /api/chat/:matchId/messages` - Get messages
- `POST /api/chat/:matchId/messages` - Send message

## Configuration

### API Service

The `ApiService` class in `lib/core/services/api_service.dart` handles all backend communication. Update the `baseUrl` constant to point to your backend.

### Storage

Local storage is managed by `StorageService`:
- **Secure Storage**: Auth tokens (encrypted)
- **Shared Preferences**: User data, profile, filters

## Features in Detail

### 1. Authentication
- Email/password registration and login
- Secure token storage
- Auto-login on app restart

### 2. Profile Management
- Multi-photo upload
- Personal information (name, age, gender, location)
- Bio and interests
- Edit profile anytime

### 3. Matching
- Swipe right to like, left to dislike
- Filter by age range, distance, gender, interests
- View all matches in one place

### 4. Chat
- Real-time messaging with matches
- Message history
- Chat list with last message preview

## Development

### Adding New Features

1. Create models in `lib/core/models/`
2. Add API methods in `lib/core/services/api_service.dart`
3. Create provider in appropriate feature folder
4. Build UI screens and widgets
5. Update routes in `lib/core/config/app_router.dart`

### State Management

The app uses Provider for state management:
- `AuthProvider` - Authentication state
- `ProfileProvider` - Profile data
- `MatchingProvider` - Matches and discovery
- `ChatProvider` - Chat messages

## Building for Production

### iOS
```bash
flutter build ios --release
```

### Android
```bash
flutter build apk --release
# or for App Bundle
flutter build appbundle --release
```

## TODO / Future Enhancements

- [ ] Implement WebSocket for real-time chat
- [ ] Add push notifications
- [ ] Implement video chat
- [ ] Add more profile customization options
- [ ] Implement super likes
- [ ] Add location-based matching
- [ ] Implement story/status feature
- [ ] Add dark mode toggle
- [ ] Implement in-app purchases
- [ ] Add social media integration

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Support

For issues and questions, please open an issue on GitHub.

## Acknowledgments

- Flutter team for the amazing framework
- All the package maintainers
- The open-source community
