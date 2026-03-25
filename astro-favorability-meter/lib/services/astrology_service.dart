/// Core astrology calculation service
/// Implements weighted scoring system for favorability

import '../models/favorability_result.dart';
import '../models/user_data.dart';

class AstrologyService {
  /// Weighted scoring system
  /// Total weight = 1.0
  static const Map<String, double> weights = {
    'moon': 0.25, // Moon vs Janma Nakshatra
    'dasha': 0.20, // Dasha / Antardasha
    'jupiter': 0.20, // Jupiter Transit
    'saturn': 0.15, // Saturn Transit
    'dayLord': 0.10, // Day Lord
    'tithi': 0.10, // Tithi / Nakshatra
  };

  /// Calculate overall favorability score based on current planetary alignment
  /// Uses hardcoded logic for demo - replaceable with real ephemeris API
  FavorabilityResult calculateFavorability(UserData userData) {
    try {
      final now = DateTime.now();

      // Calculate individual component scores (0-100)
      final moonScore = _calculateMoonScore(userData.nakshatra, now);
      final dashaScore = _calculateDashaScore(userData.dob);
      final jupiterScore = _calculateJupiterScore(userData.rasi);
      final saturnScore = _calculateSaturnScore(userData.rasi);
      final dayLordScore = _calculateDayLordScore(now.weekday);
      final tithiScore = _calculateTithiScore(userData.nakshatra);

      // Calculate weighted total score
      final totalScore = _calculateWeightedScore(
        moonScore: moonScore,
        dashaScore: dashaScore,
        jupiterScore: jupiterScore,
        saturnScore: saturnScore,
        dayLordScore: dayLordScore,
        tithiScore: tithiScore,
      );

      // Determine status
      final status = _getStatus(totalScore);

      // Store breakdown
      final breakdown = {
        'moon': moonScore,
        'dasha': dashaScore,
        'jupiter': jupiterScore,
        'saturn': saturnScore,
        'dayLord': dayLordScore,
        'tithi': tithiScore,
      };

      return FavorabilityResult(
        score: totalScore,
        status: status,
        breakdown: breakdown,
        calculatedAt: now,
      );
    } catch (e) {
      // Fallback to neutral score on error
      return FavorabilityResult(
        score: 50,
        status: 'Neutral',
        breakdown: {
          'moon': 50,
          'dasha': 50,
          'jupiter': 50,
          'saturn': 50,
          'dayLord': 50,
          'tithi': 50,
        },
        calculatedAt: DateTime.now(),
      );
    }
  }

  /// Calculate Moon compatibility score (25% weight)
  /// Based on Janma Nakshatra and current lunar position
  int _calculateMoonScore(String nakshatra, DateTime now) {
    int score = 45;

    // Bonus for favorable nakshatras
    if (nakshatra == 'Shravana' ||
        nakshatra == 'Pushya' ||
        nakshatra == 'Rohini') {
      score += 20;
    } else if (nakshatra == 'Ashwini' ||
        nakshatra == 'Mrigashira' ||
        nakshatra == 'Chitra') {
      score += 10;
    }

    // Hour-based modulation
    final hour = now.hour;
    if (hour >= 6 && hour <= 12) {
      // Morning hours - generally favorable
      score += 10;
    } else if (hour >= 18 && hour <= 22) {
      // Evening hours - moderately favorable
      score += 5;
    }

    return score.clamp(0, 100);
  }

  /// Calculate Dasha/Antardasha score (20% weight)
  /// Simplified: cycles through favorable/neutral/unfavorable
  int _calculateDashaScore(DateTime dob) {
    // Cycle through 6-hour periods
    final hour = DateTime.now().hour;
    final cycle = hour ~/ 6;

    switch (cycle % 3) {
      case 0:
        return 75; // Favorable period
      case 1:
        return 50; // Neutral period
      default:
        return 30; // Unfavorable period
    }
  }

  /// Calculate Jupiter transit score (20% weight)
  /// Jupiter is benefic - generally favorable
  int _calculateJupiterScore(String rasi) {
    // Jupiter transits vary by zodiac sign
    // This is simplified logic
    if (rasi == 'Makara' ||
        rasi == 'Simha' ||
        rasi == 'Tula' ||
        rasi == 'Vrishchika') {
      return 70; // Highly favorable for these signs
    } else if (rasi == 'Kumbha' ||
        rasi == 'Mithuna' ||
        rasi == 'Vrisha' ||
        rasi == 'Kanya') {
      return 55; // Moderately favorable
    } else {
      return 50; // Generally neutral
    }
  }

  /// Calculate Saturn transit score (15% weight)
  /// Saturn is malefic but can bring positive results through discipline
  int _calculateSaturnScore(String rasi) {
    // Saturn effects are typically challenging but constructive
    if (rasi == 'Makara' || rasi == 'Kumbha') {
      return 60; // Saturn's own signs - favorable
    } else if (rasi == 'Tula') {
      return 55; // Exaltation sign - favorable
    } else if (rasi == 'Simha' || rasi == 'Vrisha' || rasi == 'Mithuna') {
      return 30; // Challenging periods
    } else {
      return 45; // Neutral
    }
  }

  /// Calculate Day Lord score (10% weight)
  /// Based on day of week
  /// weekday: 1=Monday, 7=Sunday
  int _calculateDayLordScore(int weekday) {
    switch (weekday) {
      case 1: // Monday - Moon
        return 75; // Very favorable
      case 2: // Tuesday - Mars
        return 45; // Mixed
      case 3: // Wednesday - Mercury
        return 70; // Favorable
      case 4: // Thursday - Jupiter
        return 80; // Very favorable
      case 5: // Friday - Venus
        return 70; // Favorable
      case 6: // Saturday - Saturn
        return 40; // Challenging
      case 7: // Sunday - Sun
        return 65; // Moderately favorable
      default:
        return 50;
    }
  }

  /// Calculate Tithi/Nakshatra score (10% weight)
  /// Based on lunar day and star
  int _calculateTithiScore(String nakshatra) {
    // Certain nakshatras are inherently more auspicious
    final favorableNakshatras = [
      'Shravana',
      'Pushya',
      'Rohini',
      'Ashwini',
      'Mrigashira',
      'Chitra',
      'Swati',
      'Anuradha',
      'Jyeshtha',
    ];

    if (favorableNakshatras.contains(nakshatra)) {
      return 75;
    } else {
      return 50;
    }
  }

  /// Calculate weighted total score
  int _calculateWeightedScore({
    required int moonScore,
    required int dashaScore,
    required int jupiterScore,
    required int saturnScore,
    required int dayLordScore,
    required int tithiScore,
  }) {
    final totalScore = (
      (moonScore * weights['moon']!) +
      (dashaScore * weights['dasha']!) +
      (jupiterScore * weights['jupiter']!) +
      (saturnScore * weights['saturn']!) +
      (dayLordScore * weights['dayLord']!) +
      (tithiScore * weights['tithi']!)
    );

    return totalScore.round().clamp(0, 100);
  }

  /// Determine status based on score
  String _getStatus(int score) {
    if (score >= 61) return 'Highly Favorable';
    if (score >= 31) return 'Neutral';
    return 'Challenging';
  }
}
