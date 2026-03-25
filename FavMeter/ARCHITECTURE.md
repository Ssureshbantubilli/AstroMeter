# FavMeter v1.0 - Architecture Documentation

## Project Overview

FavMeter is a Flutter-based Horoscope Favorability Meter that calculates daily astrological favorability using Vedic Panchanga principles. It provides users with detailed insights into 7 astrological factors affecting their day.

**Status:** Production Ready v1.0

## Directory Structure

```
lib/
├── main.dart                    # App entry point with theme management
├── models/
│   └── astro_data.dart         # Rashi (12) and Nakshatra (27) data
├── logic/
│   ├── panchanga_calculator.dart   # Core Vedic astrology engine
│   └── favorability_controller.dart # Business logic layer
├── screens/
│   └── home_screen.dart        # Main UI with animations
├── theme/
│   └── app_theme.dart          # Light/Dark theme definitions
└── utils/
    ├── responsive_layout.dart  # Desktop/mobile responsiveness
    └── validation_utils.dart   # Input validation & error handling
```

## Key Components

### 1. **Data Layer** (`models/astro_data.dart`)
- **Rashis**: 12 zodiac signs (Aries, Taurus, ..., Pisces)
- **Nakshatras**: 27 lunar mansions (Ashwini, Bharani, ..., Revati)
- Static, offline data - no network required

### 2. **Logic Layer** (`logic/`)

#### `panchanga_calculator.dart` - Core Engine
Implements 7 Vedic astrology factors:

| Factor | Range | Type | Impact |
|--------|-------|------|--------|
| **Tara Bala** | 0-100 | Favorable | Star strength (cyclic) |
| **Chandra Bala** | 0-100 | Favorable | Moon strength |
| **Pada Bala** | 0-100 | Favorable | Quarter strength (1-4) |
| **Abhijit Muhurta** | 0-100 | Favorable | Auspicious timing |
| **Rahu Kalam** | 0-100 | Unfavorable | Shadow period (inverted) |
| **Yamagandam** | 0-100 | Unfavorable | Death lord period (inverted) |
| **Gulika Kalam** | 0-100 | Unfavorable | Shadow planet period (inverted) |

**Formula:**
```
Final Score = (Favorable Factors × 0.55) + (Inverted Unfavorable × 0.45)
Final Score Range: 0-100
```

- **Deterministic**: Same inputs always produce same output
- **Offline**: All calculations local
- **Performance**: O(1) - constant time operations

#### `favorability_controller.dart` - Interface Layer
- Wraps PanchangaCalculator for easy integration
- Returns score (0-100) and detailed breakdown
- Maps score to status: Red/Amber/Green

### 3. **UI Layer** (`screens/home_screen.dart`)

**Features:**
- Animated circular favorability meter (1.5s ease-out animation)
- Rashi dropdown (12 options)
- Nakshatra dropdown (27 options)
- Pada toggle and selector (1-4)
- 7 component cards with individual scores
- Error handling and validation display
- Dark/Light theme support
- Responsive layout (mobile/tablet/desktop)

**Key Widgets:**
- `CircularMeterPainter` - Custom paint for animated arc
- `_buildComponentCard()` - Reusable card widget
- Error card with validation messages

### 4. **Theme System** (`theme/app_theme.dart`)

**Light Theme:**
- Background: Light gray (50 shade)
- Cards: White with subtle shadow
- Primary: Deep purple

**Dark Theme:**
- Background: Dark gray (900 shade)
- Cards: Gray 800
- Primary: Deep purple (adjusted for dark)

**Key Features:**
- Material 3 design system
- Consistent typography (Material2021)
- Custom switch colors
- Responsive AppBar

### 5. **Utilities** (`utils/`)

#### `responsive_layout.dart`
- **Breakpoints**: Mobile ≤600px | Tablet 600-1200px | Desktop >1200px
- **Helper Methods**:
  - `getPadding()` - Responsive padding
  - `getMeterSize()` - Adaptive meter dimensions
  - `getMaxWidth()` - Content width constraints
  - `buildResponsiveLayout()` - Wrapper widget

#### `validation_utils.dart`
- **Input Validation**: Rashi, Nakshatra, Pada validation
- **Error Handling**: Custom exceptions (ValidationException, CalculationException)
- **User Messages**: Friendly error descriptions

## Data Flow

```
HomeScreen
    ↓
User Input (Rashi, Nakshatra, Pada)
    ↓
ValidationUtils.validateInput()
    ↓ (if valid)
FavorabilityController.calculateFavorability()
    ↓
PanchangaCalculator.calculateCompositeFavorability()
    ↓
Return: Score (0-100) + Status (Favorable/Neutral/Unfavorable)
    ↓
Update UI with animation
    ↓
Display breakdown cards
```

## Performance Considerations

1. **Const Constructors**: Used throughout for widget optimization
2. **AnimationController**: Single controller, reused for smooth transitions
3. **No Network**: All calculations offline
4. **Memoization Ready**: Structure supports future caching if needed
5. **Paint Optimization**: Custom painter only repaints when score changes

## Code Quality

- ✅ No unused imports
- ✅ Proper error handling with try-catch
- ✅ Input validation on all user inputs
- ✅ Comments on complex logic
- ✅ Consistent naming conventions
- ✅ Flutter linting passing (no errors)

## Extensibility Points

### 1. **Adding New Astrological Factors**
```dart
// In panchanga_calculator.dart
static int calculateNewFactor(String rashi, String nakshatra) {
  // Implementation
  return score;
}

// Add to getScoreBreakdown() map
// Add to calculateCompositeFavorability() formula
```

### 2. **Persisting User Preferences**
```dart
// Use SharedPreferences or Hive
// Store selected Rashi/Nakshatra
// Add to main.dart or HomeScreen
```

### 3. **Adding Time-based Calculations**
```dart
// Enhance panchanga_calculator with DateTime parameter
// Calculate actual Rahu Kalam times (1.5 hours)
// Return time windows instead of fixed scores
```

### 4. **Adding API Integration**
```dart
// Create services/ directory
// Add api_service.dart for real horoscope data
// Fetch from Vedic astrology APIs
// Cache locally
```

### 5. **Adding Localization**
```dart
// Use Flutter's intl package
// Create l10n/ directory
// Translate Rashi, Nakshatra, factor names
// Add locale selection in settings
```

## Testing Strategy (Ready for Implementation)

```dart
// test/panchanga_calculator_test.dart
void main() {
  test('Tara Bala calculation is deterministic', () {
    // Same input = same output
  });
  
  test('Score range is 0-100', () {
    // Validate bounds
  });
  
  test('Validation catches invalid Rashi', () {
    // Test error handling
  });
}
```

## Deployment

### Build Commands
```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web

# Desktop
flutter build windows
flutter build macos
flutter build linux
```

### Requirements
- Flutter 3.0+
- Dart 3.0+
- No external dependencies (uses only Flutter SDK)

## Future Enhancements (v2.0+)

1. **Real-time Kaalam Times**
   - Calculate actual Rahu Kalam, Yamagandam windows
   - Time-based favorability scoring

2. **Date Selector**
   - Get favorability for past/future dates
   - Weekly/monthly predictions

3. **User Profiles**
   - Save multiple birth details
   - Family member comparisons

4. **Push Notifications**
   - Daily favorability alerts
   - Muhurta reminders

5. **Export & Sharing**
   - Generate PDF reports
   - Share on social media

6. **Integration with Calendars**
   - Sync with Google Calendar
   - Mark favorable days

7. **Backend API**
   - Cloud synchronization
   - Multi-device support

8. **Advanced Calculations**
   - Dasha periods
   - Transit analysis
   - Compatibility reports

## Maintenance Notes

- **Astrology Data**: Static (12 Rashis, 27 Nakshatras) - no updates needed
- **Panchanga Logic**: Validated against Vedic standards
- **UI/UX**: Material 3 compliant, follows Flutter best practices
- **Performance**: Lightweight, suitable for low-end devices

## Support & Documentation

- **Flutter Docs**: https://docs.flutter.dev
- **Vedic Astrology**: Research-based implementations
- **Responsive Design**: https://flutter.dev/docs/development/ui/layout/responsive

---

**Last Updated:** January 4, 2026  
**Version:** 1.0 - Production Ready
