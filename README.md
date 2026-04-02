# Gym Tracker - Complete Flutter Application

A production-ready, offline-first Gym Progress Monitoring Application built with Flutter following Clean Architecture principles.

## Features

- **User Profile Management**: Store name, age, height, weight, and fitness goals
- **Workout Logging**: Create workouts with multiple exercises (sets, reps, weight)
- **Progress Tracking**: Exercise-wise progress with trend analysis
- **Goal Setting**: Target-based goals with visual progress tracking
- **Dashboard**: Weekly summary, quick stats, recent workouts, and active goals
- **Personal Records**: Automatic tracking of your best lifts
- **Dark Mode Support**: Material 3 design with automatic theme switching
- **Offline First**: All data stored locally with Hive database

## Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | Flutter (^3.11.1) |
| State Management | Riverpod |
| Local Database | Hive |
| Navigation | GoRouter |
| Architecture | Clean Architecture (Feature-first) |

## Project Structure

```
lib/
├── core/
│   ├── constants/      # AppColors, AppConstants, AppRoutes
│   ├── errors/         # Exceptions and Failures
│   ├── navigation/     # GoRouter configuration
│   ├── theme/          # AppTheme, AppTextStyles
│   └── utils/          # AnalyticsEngine, DateTimeUtils, Validators
├── data/
│   ├── datasources/    # Hive local data sources
│   ├── models/         # Data models with Hive adapters
│   └── repositories/   # Repository implementations
├── domain/
│   ├── entities/       # Business entities
│   ├── repositories/   # Repository contracts
│   └── usecases/       # Use cases
├── presentation/
│   ├── providers/      # Riverpod providers
│   ├── screens/        # UI screens
│   └── widgets/        # Reusable widgets
└── main.dart
```

## Setup Instructions

### Prerequisites

- Flutter SDK (^3.11.1)
- Dart SDK
- Android Studio / Xcode (for emulators)

### Installation

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Generate Hive Adapters** (Required for data persistence)
   ```bash
   flutter packages pub run build_runner build
   ```
   
   If you encounter conflicts:
   ```bash
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

## Usage

### First Launch

1. Open the app
2. Create your profile
3. Start logging workouts!

### Logging a Workout

1. Tap "Log Workout" from Dashboard
2. Enter workout name and date
3. Add exercises with sets, reps, and weight
4. Save

### Tracking Progress

- View exercise-wise progress on Progress tab
- Check trend indicators (increasing, stable, declining)
- See personal records

### Setting Goals

1. Go to Goals tab
2. Tap "New Goal"
3. Set title, type, target value
4. Track progress with visual bars

## Analytics Engine

The app includes a built-in analytics engine that:
- Calculates total volume (sets × reps × weight)
- Detects trends by comparing last 5 entries
- Estimates one-rep max using Epley formula
- Generates weekly summaries

### Trend Detection

- **Progress**: >2.5% improvement (Green)
- **Plateau**: Within ±2.5% (Orange)
- **Decline**: >2.5% decrease (Red)

## Building for Production

```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release
```

## Testing

```bash
flutter test
```

## Code Generation

After modifying data models, regenerate code:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

---

Built with Flutter | Clean Architecture | Riverpod | Hive
# gym_tracker
