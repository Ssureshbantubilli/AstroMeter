# FavMeter - Horoscope Favorability Meter v1.0

A production-ready Flutter application that calculates daily horoscope favorability using authentic Vedic Panchanga (five-fold) astrology principles.

## Features

✨ **Real Vedic Astrology Engine**
- 7 astrological factors: Tara Bala, Chandra Bala, Pada Bala, Abhijit Muhurta, Rahu Kalam, Yamagandam, Gulika Kalam
- Deterministic calculations (same inputs = same results)
- Completely offline - no internet required

🎨 **Beautiful UI**
- Animated circular favorability meter (0-100)
- Color-coded indicators: 🟢 Favorable (66-100), 🟡 Neutral (33-65), 🔴 Unfavorable (0-32)
- Detailed score breakdown cards
- Smooth animations and transitions
- Dark mode support
- Responsive design (mobile, tablet, desktop)

🔧 **User Inputs**
- Rashi selector (12 zodiac signs)
- Nakshatra selector (27 lunar mansions)
- Optional Pada selector (quarter of nakshatra, 1-4)

## Quick Start

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- iOS/Android/Web development environment (optional)

### Installation

1. **Clone the repository:**
```bash
git clone https://github.com/yourusername/favmeter.git
cd favmeter
```

2. **Get dependencies:**
```bash
flutter pub get
```

3. **Run the app:**
```bash
flutter run
```

### Build for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web

# Desktop (Windows/macOS/Linux)
flutter build windows   # or macos/linux
```

## App Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── astro_data.dart         # Rashi & Nakshatra data
├── logic/
│   ├── panchanga_calculator.dart   # Vedic astrology engine
│   └── favorability_controller.dart # Business logic
├── screens/
│   └── home_screen.dart        # Main UI
├── theme/
│   └── app_theme.dart          # Light/Dark themes
└── utils/
    ├── responsive_layout.dart  # Responsive design
    └── validation_utils.dart   # Input validation
```

## How It Works

### Favorability Score Calculation

FavMeter calculates a composite score (0-100) by combining:

**Favorable Factors (55% weight):**
- Tara Bala (Star Strength): 0-100
- Chandra Bala (Moon Strength): 0-100
- Pada Bala (Quarter Strength): 0-100
- Abhijit Muhurta (Auspicious Timing): 0-100

**Unfavorable Factors (45% weight, inverted):**
- Rahu Kalam (Shadow Period): 0-100
- Yamagandam (Death Lord Period): 0-100
- Gulika Kalam (Shadow Planet Period): 0-100

**Formula:**
```
Score = (Favorable × 0.55) + (100 - Unfavorable × 0.45)
```

### Score Interpretation

| Score | Status | Color | Interpretation |
|-------|--------|-------|-----------------|
| 66-100 | Favorable | 🟢 Green | Good time for important activities |
| 33-65 | Neutral | 🟡 Amber | Mixed energies, proceed with caution |
| 0-32 | Unfavorable | 🔴 Red | Challenging period, take precautions |

## Features in Detail

### 1. Rashi Selection
Choose your zodiac sign (Aries, Taurus, Gemini, Cancer, Leo, Virgo, Libra, Scorpio, Sagittarius, Capricorn, Aquarius, Pisces)

### 2. Nakshatra Selection
Select your birth nakshatra from 27 lunar mansions

### 3. Optional Pada
Toggle Pada (quarter of nakshatra) for refined calculations:
- Pada 1: 95 (Strong)
- Pada 2: 80 (Good)
- Pada 3: 65 (Moderate)
- Pada 4: 50 (Weak)

### 4. Animated Meter
Visual representation of favorability with smooth 1.5-second animation

### 5. Component Breakdown
See how each factor contributes to your total score:
- ⭐ Tara Bala
- 🌙 Chandra Bala
- 4️⃣ Pada Bala
- ⏱️ Abhijit Muhurta
- ⛔ Rahu Kalam
- ⚠️ Yamagandam
- ☁️ Gulika Kalam

### 6. Dark Mode
Automatic dark/light theme based on system settings, with manual override

## Technical Highlights

✅ **Production Ready**
- Comprehensive error handling
- Input validation on all user inputs
- No external dependencies
- Offline-first architecture

✅ **Performance Optimized**
- Const constructors throughout
- Efficient animations
- O(1) calculation time
- Minimal memory footprint

✅ **Responsive Design**
- Mobile-first layout
- Tablet optimization
- Desktop-friendly (1200px+)
- Adapts to all screen sizes

✅ **Clean Architecture**
- Separated concerns (UI, Logic, Data)
- Reusable utilities
- Extensible design
- Well-documented code

## Development

### Project Structure Notes

- **No External Dependencies**: Uses only Flutter SDK for maximum compatibility
- **Deterministic Calculations**: All results are reproducible
- **Stateless Logic**: Easy to test and maintain
- **Theme Centralization**: Single source of truth for styling

### Code Quality

```bash
# Run analysis
flutter analyze

# Run tests
flutter test

# Format code
dart format lib/
```

## Troubleshooting

### App won't run
```bash
flutter clean
flutter pub get
flutter run 1
```

### Build errors
- Update Flutter: `flutter upgrade`
- Clear build: `flutter clean`
- Check dependencies: `flutter doctor`

### Dark mode not working
- Check system theme settings
- Restart the app
- Toggle theme button in app (if available)

## Future Roadmap (v2.0+)

- 📅 Date selector for past/future favorability
- 🔔 Daily push notifications
- 📊 Weekly/monthly predictions
- 👥 Family member comparisons
- 📱 Multi-device sync with cloud
- 📤 PDF export and sharing
- 🗓️ Calendar integration
- 📈 Advanced astrological calculations (Dasha, Transit)

## Architecture & Extensibility

For detailed architecture documentation, see [ARCHITECTURE.md](ARCHITECTURE.md)

### Key Extension Points:
1. **Adding new astrological factors** in `panchanga_calculator.dart`
2. **Persisting user preferences** with SharedPreferences/Hive
3. **Time-based calculations** with DateTime parameters
4. **API integration** for real horoscope data
5. **Localization** with Flutter's intl package

## License

MIT License - See LICENSE file for details

## Support

For issues, feature requests, or questions:
- 📧 Email: support@favmeter.com
- 🐛 GitHub Issues: [Report a bug](https://github.com/yourusername/favmeter/issues)
- 💡 Discussions: [Ask a question](https://github.com/yourusername/favmeter/discussions)

## Credits

- **Vedic Astrology References**: Jyotish Shastra principles
- **Flutter Framework**: Google Flutter team
- **Design System**: Material 3 guidelines

---

**Version:** 1.0 - Production Ready  
**Last Updated:** January 4, 2026  
**Status:** ✅ Stable

**Download FavMeter today and get accurate daily horoscope favorability scores!**
