# Astro Favorability Meter

A premium astrology-based favorability meter mobile app for Android & iOS built with Flutter.

## 🌟 Features

- **One-Tap Favorability Check**: Instant planetary alignment analysis
- **Circular Gauge Display**: Beautiful animated circular meter (0-100%)
- **Weighted Scoring System**: 
  - Moon vs Janma Nakshatra (25%)
  - Dasha / Antardasha (20%)
  - Jupiter Transit (20%)
  - Saturn Transit (15%)
  - Day Lord (10%)
  - Tithi / Nakshatra (10%)
- **Real-time Favorability Status**: Highly Favorable / Neutral / Challenging
- **Smooth Animations**: Glow effects, scale transitions, arc progress animation
- **Dark Theme**: Minimal, spiritual, calming interface
- **Haptic Feedback**: Soft vibration on button tap

## 🛠 Tech Stack

- **Framework**: Flutter 3.0+
- **State Management**: Provider 6.0+
- **UI**: Material 3 + Custom Animations
- **Architecture**: Clean Architecture (UI → Logic → Service)

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point with Provider setup
├── screens/
│   └── home_screen.dart           # Main favorability meter screen
├── widgets/
│   ├── favorability_meter.dart    # Circular gauge widget
│   └── custom_button.dart         # Reusable button with animations
├── models/
│   ├── favorability_result.dart   # Score & breakdown model
│   └── user_data.dart             # Birth data model
├── services/
│   └── astrology_service.dart     # Weighted scoring logic
├── providers/
│   └── favorability_provider.dart # State management
└── utils/
    └── theme.dart                 # Dark theme configuration
```

## ⚡ Quick Start

### Prerequisites
- Flutter SDK 3.0+ ([Install](https://flutter.dev/docs/get-started/install))
- Xcode (for iOS) or Android Studio (for Android)

### Installation

```bash
# Clone or navigate to project
cd astro-favorability-meter

# Install dependencies
flutter pub get

# Run tests
flutter test

# Run on device/simulator
flutter run
```

### Run on Specific Device

```bash
# iOS Simulator
flutter run -d "iPhone 15"

# Android Emulator
flutter run -d emulator-5554

# Physical Device
flutter run
```

## 🎨 Key Components

### FavorabilityMeter Widget
- Smooth arc animation (0 → score)
- Color-coded gradient (Red → Yellow → Green)
- Glow effect when score > 60%
- Real-time percentage display

### AstrologyService
- Hardcoded logic (demo) - easily replaceable with real ephemeris API
- Weighted calculation system
- Breakdown of all 6 factors
- Daily caching ready

### FavorabilityProvider
- Real-time favorability state
- Refresh mechanism with loading state
- User data management

## 📋 Sample User Data

Currently using hardcoded sample:
- **Name**: User
- **Rasi**: Makara (Capricorn)
- **Nakshatra**: Shravana (Lunar Mansion)
- **DOB**: 21 Nov 1982, 21:10
- **Location**: Visakhapatnam, India

Replace in `lib/providers/favorability_provider.dart`

## 🚀 Future Enhancements

1. **Real Ephemeris Integration**
   - Swiss Ephemeris API
   - Real-time planetary calculations

2. **Additional Screens**
   - Breakdown view (swipe-up sheet)
   - Time window timeline (hourly bands)
   - Settings screen (birth details, theme, language)

3. **Localization**
   - English, Telugu, Marathi support

4. **Advanced Features**
   - Hourly favorability timeline
   - Push notifications
   - User preferences persistence
   - Dark/Soft theme toggle

## 🧪 Testing

All widgets tested with Provider integration:

```bash
flutter test
```

Tests validate:
- ✅ HomeScreen displays meter and button
- ✅ Button tap triggers favorability refresh
- ✅ Provider state management

## 📝 License

Proprietary - Astro Favorability Meter

---

**Status**: ✅ Production-ready (demo logic) | Awaiting real ephemeris API integration
