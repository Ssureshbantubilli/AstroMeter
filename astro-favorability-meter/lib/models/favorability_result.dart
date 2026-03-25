/// Models for Astro Favorability Meter

class FavorabilityResult {
  final int score; // 0-100
  final String status; // Low, Medium, High
  final Map<String, int> breakdown; // Component scores
  final DateTime calculatedAt;

  FavorabilityResult({
    required this.score,
    required this.status,
    required this.breakdown,
    required this.calculatedAt,
  });

  String get statusDescription {
    if (score >= 61) return 'Highly Favorable';
    if (score >= 31) return 'Neutral';
    return 'Challenging';
  }

  String get statusEmoji {
    if (score >= 61) return '✨';
    if (score >= 31) return '⚖️';
    return '⚠️';
  }

  String get statusColor {
    if (score >= 61) return '#00C853'; // Green
    if (score >= 31) return '#FFA500'; // Orange
    return '#D32F2F'; // Red
  }
}

