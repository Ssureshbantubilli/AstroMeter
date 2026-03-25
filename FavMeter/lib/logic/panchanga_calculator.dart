// Panchanga (Five-fold) calculator for authentic Vedic astrology
// Provides deterministic calculations based on Rashi, Nakshatra, and Pada

import '../models/astro_data.dart';

class PanchangaCalculator {
  /// Index of Rashi (0-11)
  static int getRashiIndex(String rashi) {
    return AstroData.rashis.indexOf(rashi);
  }

  /// Index of Nakshatra (0-26)
  static int getNakshatraIndex(String nakshatra) {
    return AstroData.nakshatras.indexOf(nakshatra);
  }

  // ============ TARA BALA (Star Strength) ============
  /// Calculates Tara Bala (0-100) based on birth nakshatra
  /// Tara is one of the 27 nakshatras and affects favorability
  static int calculateTaraBala(String nakshatra) {
    final nakshatraIndex = getNakshatraIndex(nakshatra);
    if (nakshatraIndex == -1) return 50;

    // Tara Bala cycle repeats every 9 nakshatras
    // Each position has different strength
    final taraCycle = nakshatraIndex % 9;

    // Strength distribution (0-8 position in cycle)
    const taraStrengths = [80, 60, 40, 20, 100, 90, 70, 50, 30];
    return taraStrengths[taraCycle];
  }

  // ============ CHANDRA BALA (Moon Strength) ============
  /// Calculates Chandra Bala (0-100) based on Nakshatra and Rashi
  /// Moon strength affects daily favorability
  static int calculateChandraBala(String nakshatra, String rashi) {
    final nakshatraIndex = getNakshatraIndex(nakshatra);
    final rashiIndex = getRashiIndex(rashi);

    if (nakshatraIndex == -1 || rashiIndex == -1) return 50;

    // Combination-based strength calculation
    int combinedValue = (nakshatraIndex + rashiIndex * 3) % 100;

    // Map to 0-100 scale with bias towards favorable
    int strength = ((combinedValue * 80 / 100) + 20).toInt();
    return strength.clamp(20, 100).toInt();
  }

  // ============ PADA (Quarter of Nakshatra) ============
  /// Calculates Pada strength (0-100)
  /// Pada 1 (strong), Pada 2 (good), Pada 3 (moderate), Pada 4 (weak)
  static int calculatePadaBala(int pada) {
    const padaStrengths = {1: 95, 2: 80, 3: 65, 4: 50};
    return padaStrengths[pada] ?? 50;
  }

  // ============ RAHU KALAM (Inauspicious Time) ============
  /// Rahu Kalam lasts 1.5 hours based on weekday
  /// Returns inauspiciousness factor (0-100, higher = worse)
  /// Current implementation uses deterministic daily slot
  static int calculateRahuKalam(String rashi) {
    // Rahu Kalam assigned by Rashi (deterministic, offline)
    // Maps each Rashi to a severity level
    const rahuIntensity = {
      'Aries': 75,
      'Taurus': 60,
      'Gemini': 45,
      'Cancer': 90,
      'Leo': 55,
      'Virgo': 40,
      'Libra': 65,
      'Scorpio': 85,
      'Sagittarius': 50,
      'Capricorn': 70,
      'Aquarius': 35,
      'Pisces': 80,
    };
    return rahuIntensity[rashi] ?? 60;
  }

  // ============ YAMAGANDAM (Time of Death Lord) ============
  /// Another inauspicious period (approximately 1.5 hours)
  /// Complementary to Rahu Kalam
  static int calculateYamagandam(String rashi) {
    const yamaIntensity = {
      'Aries': 55,
      'Taurus': 70,
      'Gemini': 65,
      'Cancer': 45,
      'Leo': 80,
      'Virgo': 50,
      'Libra': 60,
      'Scorpio': 40,
      'Sagittarius': 75,
      'Capricorn': 50,
      'Aquarius': 85,
      'Pisces': 55,
    };
    return yamaIntensity[rashi] ?? 60;
  }

  // ============ GULIKA KALAM (Shadow Planet's Time) ============
  /// Period of Gulika (shadow planet, similar to Rahu/Ketu)
  /// Lasts approximately 1 hour
  static int calculateGulikaKalam(String rashi) {
    const gulikaIntensity = {
      'Aries': 65,
      'Taurus': 50,
      'Gemini': 70,
      'Cancer': 60,
      'Leo': 45,
      'Virgo': 75,
      'Libra': 55,
      'Scorpio': 50,
      'Sagittarius': 65,
      'Capricorn': 80,
      'Aquarius': 55,
      'Pisces': 70,
    };
    return gulikaIntensity[rashi] ?? 60;
  }

  // ============ ABHIJIT MUHURTA (Auspicious Time) ============
  /// Most auspicious 48-minute period
  /// Occurs around midday
  static int calculateAbhijitMuhurta(String nakshatra, String rashi) {
    final nakshatraIndex = getNakshatraIndex(nakshatra);
    final rashiIndex = getRashiIndex(rashi);

    if (nakshatraIndex == -1 || rashiIndex == -1) return 0;

    // Abhijit occurs for certain Nakshatra-Rashi combinations
    // Calculate probability of occurring today (0-100)
    final combinedIndex = (nakshatraIndex + rashiIndex * 2) % 27;

    // Higher score = more likely to have Abhijit today
    int abhijitScore = ((combinedIndex % 10) * 10) + 30;
    return abhijitScore.clamp(30, 100).toInt();
  }

  // ============ OVERALL FAVORABILITY CALCULATION ============
  /// Comprehensive favorability score combining all factors
  /// Returns score 0-100
  static int calculateCompositeFavorability({
    required String rashi,
    required String nakshatra,
    required int pada,
    required bool includePada,
  }) {
    // Get all components
    int taraBala = calculateTaraBala(nakshatra);
    int chandraBala = calculateChandraBala(nakshatra, rashi);
    int padaBala = includePada ? calculatePadaBala(pada) : 50;

    int rahuKalam = calculateRahuKalam(rashi);
    int yamagandam = calculateYamagandam(rashi);
    int gulikaKalam = calculateGulikaKalam(rashi);

    int abhijitMuhurta = calculateAbhijitMuhurta(nakshatra, rashi);

    // Combine favorable factors (higher is better)
    double favorableScore =
        (taraBala * 0.20 +
            chandraBala * 0.20 +
            padaBala * 0.15 +
            abhijitMuhurta * 0.25) /
        0.80;

    // Combine unfavorable factors and invert (lower is better)
    double unfavorableScore =
        (rahuKalam * 0.15 + yamagandam * 0.20 + gulikaKalam * 0.15) / 0.50;
    unfavorableScore = 100 - unfavorableScore;

    // Weighted combination
    double weightedScore = (favorableScore * 0.55 + unfavorableScore * 0.45);
    int finalScore = (weightedScore.round()).clamp(0, 100).toInt();

    return finalScore;
  }

  /// Get detailed breakdown of score components
  static Map<String, dynamic> getScoreBreakdown({
    required String rashi,
    required String nakshatra,
    required int pada,
    required bool includePada,
  }) {
    return {
      'taraBala': calculateTaraBala(nakshatra),
      'chandraBala': calculateChandraBala(nakshatra, rashi),
      'padaBala': includePada ? calculatePadaBala(pada) : 50,
      'rahuKalam': calculateRahuKalam(rashi),
      'yamagandam': calculateYamagandam(rashi),
      'gulikaKalam': calculateGulikaKalam(rashi),
      'abhijitMuhurta': calculateAbhijitMuhurta(nakshatra, rashi),
    };
  }
}
