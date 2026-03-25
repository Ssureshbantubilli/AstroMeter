/// Moon Rāśi, Nakṣatra & Pada Calculator (Simplified)
/// 
/// Minimal calculator for Vedic astrology:
/// - Moon's Rāśi (zodiac sign)
/// - Moon's Nakṣatra (lunar mansion)
/// - Nakṣatra Pada (1-4)
///
/// Licensed: Public Domain / MIT

import 'dart:math' as math;

/// Output contract: Immutable lunar data
class MoonLunarData {
  final String raasi;
  final String nakshatra;
  final int pada;

  const MoonLunarData({
    required this.raasi,
    required this.nakshatra,
    required this.pada,
  });

  Map<String, dynamic> toJson() => {
    'raasi': raasi,
    'nakshatra': nakshatra,
    'pada': pada,
  };

  @override
  String toString() => 'MoonLunarData(raasi: $raasi, nakshatra: $nakshatra, pada: $pada)';
}

class MoonCalculator {
  // Rāśi names (12 signs)
  static const List<String> RAASI_NAMES = [
    'Mesha', 'Vrishabha', 'Mithuna', 'Karka', 'Simha', 'Kanya',
    'Tula', 'Vrischika', 'Dhanu', 'Makara', 'Kumbha', 'Meena',
  ];

  // Nakṣatra names (27 stars)
  static const List<String> NAKSHATRA_NAMES = [
    'Ashwini', 'Bharani', 'Krittika', 'Rohini', 'Mrigashira', 'Ardra',
    'Punarvasu', 'Pushya', 'Ashlesha', 'Magha', 'Purva Phalguni', 'Uttara Phalguni',
    'Hasta', 'Chitra', 'Swati', 'Vishakha', 'Anuradha', 'Jyeshtha',
    'Mula', 'Purva Ashadha', 'Uttara Ashadha', 'Shravana', 'Dhanishta', 'Shatabhisha',
    'Purva Bhadrapada', 'Uttara Bhadrapada', 'Revati',
  ];

  static const double RAASI_SPAN = 30.0;
  static const double NAKSHATRA_SPAN = 13.333333;
  static const double PADA_SPAN = 3.333333;

  /// Calculate Moon position (Rāśi, Nakṣatra, Pada)
  static Future<MoonLunarData> calculateMoonPosition({
    required String dateOfBirth,
    required String timeOfBirth,
    required double latitude,
    required double longitude,
    required String timezone,
  }) async {
    // Parse date/time
    final date = DateTime.parse(dateOfBirth);
    final time = timeOfBirth.split(':');
    final hour = int.parse(time[0]);
    final minute = int.parse(time[1]);
    final second = int.parse(time[2]);

    // Create datetime
    var dt = DateTime(date.year, date.month, date.day, hour, minute, second);

    // Convert to UTC
    if (timezone.startsWith('+') || timezone.startsWith('-')) {
      final sign = timezone[0] == '+' ? 1 : -1;
      final parts = timezone.substring(1).split(':');
      final tzHour = int.parse(parts[0]);
      final tzMin = int.parse(parts[1]);
      final offsetMinutes = sign * (tzHour * 60 + tzMin);
      dt = dt.subtract(Duration(minutes: offsetMinutes));
    }

    // Calculate Julian Day
    int y = dt.year;
    int m = dt.month;
    int d = dt.day;
    if (m <= 2) {
      y -= 1;
      m += 12;
    }
    int a = y ~/ 100;
    int b = 2 - a + (a ~/ 4);
    double jd = (365.25 * (y + 4716)).floor().toDouble() +
        (30.6001 * (m + 1)).floor().toDouble() +
        d.toDouble() +
        b.toDouble() -
        1524.5 +
        (dt.hour + dt.minute / 60.0 + dt.second / 3600.0) / 24.0;

    // Calculate Moon's tropical longitude
    double t = (jd - 2451545.0) / 36525.0;
    double l = 218.3164477 + 481267.88123421 * t - 0.0015786 * t * t;
    double d_anom = 297.8501921 + 445267.1114034 * t - 0.0018819 * t * t;
    double m_anom = 134.9633964 + 477198.8674591 * t + 0.0088542 * t * t;
    
    // Convert to radians
    d_anom = d_anom * math.pi / 180.0;
    m_anom = m_anom * math.pi / 180.0;
    
    double correction = 6.2886 * math.sin(m_anom) +
        1.2740 * math.sin(2 * d_anom - m_anom) -
        1.1235 * math.sin(2 * d_anom) +
        0.1027 * math.sin(2 * m_anom);
    
    double trop_lon = l + correction;
    trop_lon = (trop_lon % 360.0 + 360.0) % 360.0;

    // Calculate Lahiri Ayanāṁśa
    double ayn = 22.197 + (jd - 2415020.5) / 36525.0 * 100.0 * 50.256789 / 3600.0;

    // Sidereal longitude
    double sid_lon = trop_lon - ayn;
    sid_lon = (sid_lon % 360.0 + 360.0) % 360.0;

    // Calculate Rāśi, Nakṣatra, Pada
    int rasi_idx = (sid_lon / RAASI_SPAN).floor() % 12;
    int nak_idx = (sid_lon / NAKSHATRA_SPAN).floor() % 27;
    double offset = sid_lon - (nak_idx * NAKSHATRA_SPAN);
    int pada = (offset / PADA_SPAN).floor() + 1;
    pada = pada.clamp(1, 4);

    return MoonLunarData(
      raasi: RAASI_NAMES[rasi_idx],
      nakshatra: NAKSHATRA_NAMES[nak_idx],
      pada: pada,
    );
  }
}
