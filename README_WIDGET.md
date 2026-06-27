# Someday On This Day

A Flutter widget-app that displays historical facts for today, with both an Android home-screen widget and a mobile app.

## Features

- **App**: Browse historical facts for today with light/dark theme support
- **Widget**: Display the top fact directly on your home screen
- **V1**: Hardcoded facts; curated from Wikipedia's "On This Day" section
- **V2 (Planned)**: Wikipedia API integration with interestingness scoring

## Setup

### Prerequisites

- Flutter 3.11.5+
- Android SDK (for building the widget)
- An Android device or emulator

### Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Build and run the app:
```bash
flutter run
```

## Android Widget

The widget displays the most recent fact loaded by the app. When you open the app, facts are automatically saved to `SharedPreferences`, which the widget reads.

### Adding the Widget

1. Run the app at least once to load facts
2. Long-press your Android home screen
3. Select "Widgets"
4. Find and add "Someday On This Day"
5. Tap the widget to open the app

### Widget Files

- `android/app/src/main/kotlin/com/example/someday_on_this_day/FactWidgetProvider.kt` – Widget provider
- `android/app/src/main/res/layout/fact_widget.xml` – Widget UI layout
- `android/app/src/main/res/xml/fact_widget_info.xml` – Widget metadata

## App Structure

- `lib/main.dart` – App entry point and UI
- `lib/models/historical_event.dart` – Fact data model
- `lib/services/fact_service.dart` – Loads hardcoded facts
- `lib/services/widget_service.dart` – Saves facts to SharedPreferences
- `lib/data/hardcoded_events.dart` – Hardcoded facts by month/day
- `lib/app_info.dart` – App metadata

## Development

### Running

```bash
flutter run
```

### Hot Reload

Changes are reflected live:
```bash
r   - Hot reload
R   - Hot restart
q   - Quit
```

### Building for Release

```bash
flutter build apk
```

## Future (V2)

- [ ] Wikipedia API integration (`/thisday` endpoint)
- [ ] Interestingness scoring algorithm
- [ ] Periodic widget updates
- [ ] Settings screen (language, update frequency)
- [ ] Google Play Store release

## License

MIT
