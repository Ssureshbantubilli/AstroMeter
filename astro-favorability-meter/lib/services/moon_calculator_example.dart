/// Example: How "Fav Meter" Consumes Moon Calculator
/// 
/// This demonstrates the clean integration boundary between:
/// - MoonCalculator (raw astronomical data)
/// - FavMeter (interpretation & favorability scoring)

import 'package:astro_favorability_meter/services/moon_calculator.dart';

/// Example: Favorability Interpretation Layer
/// (This is what FavMeter will use)
class MoonFavorabilityInterpreter {
  /// Raw Moon data from calculator
  final MoonLunarData moonData;

  MoonFavorabilityInterpreter(this.moonData);

  /// Example: Get favorability description
  String getFavorabilityDescription() {
    return '''
Lunar Position Analysis
─────────────────────────────────────────
Rāśi (Zodiac):     ${moonData.raasi}
Nakṣatra (Star):   ${moonData.nakshatra}
Pada (Division):   ${moonData.pada}
Sidereal Lon:      ${moonData.moonSiderealLongitude.toStringAsFixed(2)}°
Confidence:        ${moonData.confidence}

Note: Confidence indicates measurement reliability.
"Boundary Zone" means the Moon is near sign/star boundaries
and additional verification may be recommended.
    ''';
  }

  /// Example: Favorable nakṣatras for activities
  bool isNakshatraFavorableFor(String activity) {
    // This is just an example; real logic would be more complex
    const favorableNakshatras = {
      'marriage': ['Hasta', 'Pushya', 'Anuradha', 'Shravana'],
      'business': ['Ashwini', 'Rohini', 'Magha', 'Uttara Phalguni'],
      'travel': ['Ashwini', 'Punarvasu', 'Swati', 'Shravana'],
      'learning': ['Krittika', 'Magha', 'Chitra', 'Dhanishta'],
    };

    final favourable = favorableNakshatras[activity] ?? [];
    return favourable.contains(moonData.nakshatra);
  }

  /// Example: Rāśi-based compatibility
  bool isRaasiCompatibleWith(String otherRaasi) {
    // Simplified compatibility map
    const compatibility = {
      'Mesha': ['Simha', 'Dhanu'],
      'Vrishabha': ['Kanya', 'Makara'],
      'Mithuna': ['Tula', 'Kumbha'],
      'Karka': ['Vrischika', 'Meena'],
      'Simha': ['Mesha', 'Dhanu'],
      'Kanya': ['Vrishabha', 'Makara'],
      'Tula': ['Mithuna', 'Kumbha'],
      'Vrischika': ['Karka', 'Meena'],
      'Dhanu': ['Mesha', 'Simha'],
      'Makara': ['Vrishabha', 'Kanya'],
      'Kumbha': ['Mithuna', 'Tula'],
      'Meena': ['Karka', 'Vrischika'],
    };

    return compatibility[moonData.raasi]?.contains(otherRaasi) ?? false;
  }
}

// ─────────────────────────────────────────────────────────────
// USAGE EXAMPLE: How FavMeter integrates Moon Calculator
// ─────────────────────────────────────────────────────────────

Future<void> exampleUsage() async {
  // Step 1: Calculate Moon position at birth
  final moonData = await MoonCalculator.calculateMoonPosition(
    dateOfBirth: '1982-11-21',
    timeOfBirth: '21:10:00',
    latitude: 17.6868,
    longitude: 83.2185,
    timezone: '+05:30',
  );

  // Step 2: Create favorability interpreter
  final interpreter = MoonFavorabilityInterpreter(moonData);

  // Step 3: Use for interpretation
  print(interpreter.getFavorabilityDescription());

  // Step 4: Check activity favorability
  print('Favorable for marriage? '
      '${interpreter.isNakshatraFavorableFor('marriage')}');

  // Step 5: Check compatibility
  print('Compatible with Meena? '
      '${interpreter.isRaasiCompatibleWith('Meena')}');

  // Step 6: Serialize for storage
  final json = moonData.toJson();
  print('Stored data: $json');
}

// ─────────────────────────────────────────────────────────────
// DESIGN PRINCIPLES:
// ─────────────────────────────────────────────────────────────
//
// ✅ SEPARATION OF CONCERNS:
//    - MoonCalculator = Pure astronomy (no interpretation)
//    - FavMeter = Interpretation layer (uses MoonCalculator output)
//
// ✅ STABLE OUTPUT CONTRACT:
//    - MoonLunarData structure is immutable
//    - JSON serialization is standardized
//    - Ensures FavMeter can evolve independently
//
// ✅ OFFLINE-FIRST ARCHITECTURE:
//    - MoonCalculator has no external dependencies
//    - Results can be cached/stored
//    - Deterministic output
//
// ✅ MODULAR DESIGN:
//    - MoonCalculator is a pure service module
//    - Can be tested independently
//    - Can be replaced/upgraded without affecting FavMeter
//
// ─────────────────────────────────────────────────────────────
