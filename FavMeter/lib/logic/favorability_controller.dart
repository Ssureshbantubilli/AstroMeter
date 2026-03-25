// Favorability controller using real Panchanga logic
import 'panchanga_calculator.dart';

class FavorabilityController {
  /// Calculates favorability score (0-100) based on real Panchanga logic
  static int calculateFavorability({
    required String rashi,
    required String nakshatra,
    required int pada,
    required bool includePada,
  }) {
    return PanchangaCalculator.calculateCompositeFavorability(
      rashi: rashi,
      nakshatra: nakshatra,
      pada: pada,
      includePada: includePada,
    );
  }

  /// Returns the color category based on favorability score
  /// Green: 66-100 (Favorable)
  /// Amber: 33-65 (Neutral)
  /// Red: 0-32 (Unfavorable)
  static FavorabilityStatus getStatus(int score) {
    if (score >= 66) {
      return FavorabilityStatus.favorable;
    } else if (score >= 33) {
      return FavorabilityStatus.neutral;
    } else {
      return FavorabilityStatus.unfavorable;
    }
  }

  /// Get detailed score breakdown
  static Map<String, dynamic> getScoreBreakdown({
    required String rashi,
    required String nakshatra,
    required int pada,
    required bool includePada,
  }) {
    return PanchangaCalculator.getScoreBreakdown(
      rashi: rashi,
      nakshatra: nakshatra,
      pada: pada,
      includePada: includePada,
    );
  }
}

enum FavorabilityStatus { favorable, neutral, unfavorable }

extension FavorabilityStatusExtension on FavorabilityStatus {
  String get label {
    switch (this) {
      case FavorabilityStatus.favorable:
        return 'Favorable';
      case FavorabilityStatus.neutral:
        return 'Neutral';
      case FavorabilityStatus.unfavorable:
        return 'Unfavorable';
    }
  }

  String get message {
    switch (this) {
      case FavorabilityStatus.favorable:
        return 'Excellent day ahead! Good time for important activities.';
      case FavorabilityStatus.neutral:
        return 'Mixed energies today. Proceed with caution.';
      case FavorabilityStatus.unfavorable:
        return 'Challenging period. Take precautions for important tasks.';
    }
  }
}
