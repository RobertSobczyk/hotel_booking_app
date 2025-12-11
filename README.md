# Flutter Hotel Booking App

A Flutter application for browsing and managing hotel favorites with Clean Architecture, Bloc state management, and comprehensive unit tests.

## Features

- **Bottom Navigation**: Overview, Hotels, Favorites, Account tabs
- **Hotels**: API integration with loading/error states, pull-to-refresh
- **Favorites**: Heart icon toggle, persistent local storage (SharedPreferences)
- **Clean Architecture**: Separated domain, data, and presentation layers
- **Bloc/Cubit**: State management for business logic
- **Auto Route**: Navigation with type-safe routing
- **27 Unit Tests**: UseCases, Cubits, Repositories

## Quick Start

```bash
# Install dependencies
flutter pub get

# Run code generation (if needed)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Run tests
flutter test
```

## API Endpoint

- **Hotels API**: `http://d3ttsq6u5udup6.cloudfront.net/hotels.json`

## Architecture

```
lib/
├── core/          # Constants, errors, network config
├── data/          # Data sources, models, repositories impl
├── domain/        # Entities, repository interfaces, use cases
└── presentation/  # UI pages, Cubits, routes
```

## State Management

- **Bloc/Cubit** for state management
- **Freezed** for immutable state classes
- **Dartz** for functional error handling (Either<Failure, Success>)

## Testing

- **27 unit tests** covering UseCases, Cubits, and Repositories
- **Coverage**: All business logic tested with mocktail and bloc_test

```bash
flutter test --coverage
```

## Key Dependencies

```yaml
flutter_bloc: ^9.1.1      # State management
auto_route: ^10.3.0       # Navigation
freezed: ^3.2.3           # Immutable models
shared_preferences: ^2.2.2 # Local storage
dio: ^5.4.0               # HTTP client
```

## Project Status

**Required Features**: ✅ Complete

- Bottom navigation with 4 tabs
- Hotels tab with API, loading, error handling
- Favorites with local storage
- Bloc state management
- Auto Route navigation
- Clean Architecture
- Unit tests

---

Built with Flutter 3.29.2+ • Clean Architecture • Bloc Pattern
