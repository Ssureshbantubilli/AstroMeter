/// Birth chart calculator - Calculates Rasi and Nakshatra from birth details

class BirthChartCalculator {
  /// Calculate Nakshatra from lunar longitude (0-360 degrees)
  /// Each Nakshatra occupies 13°20' (13.333 degrees)
  static String calculateNakshatra(double moonLongitude) {
    const List<String> nakshatras = [
      'Ashwini',
      'Bharani',
      'Krittika',
      'Rohini',
      'Mrigashira',
      'Ardra',
      'Punarvasu',
      'Pushya',
      'Ashlesha',
      'Magha',
      'Purva Phalguni',
      'Uttara Phalguni',
      'Hasta',
      'Chitra',
      'Swati',
      'Vishakha',
      'Anuradha',
      'Jyeshtha',
      'Mula',
      'Purva Ashadha',
      'Uttara Ashadha',
      'Shravana',
      'Dhanishtha',
      'Shatabhisha',
      'Purva Bhadrapada',
      'Uttara Bhadrapada',
      'Revati',
    ];

    // Normalize longitude to 0-360
    double normalized = moonLongitude % 360;
    if (normalized < 0) normalized += 360;

    // Each nakshatra is 360/27 = 13.333 degrees
    int nakshatraIndex = (normalized / 13.333).floor();
    if (nakshatraIndex >= 27) nakshatraIndex = 26;

    return nakshatras[nakshatraIndex];
  }

  /// Calculate Rasi from sun longitude (0-360 degrees)
  /// Each Rasi occupies 30 degrees
  /// Starting from Mesha (Aries) at 0°
  static String calculateRasi(double sunLongitude) {
    const List<String> rasis = [
      'Mesha',        // Aries (0-30°)
      'Vrisha',       // Taurus (30-60°)
      'Mithuna',      // Gemini (60-90°)
      'Karka',        // Cancer (90-120°)
      'Simha',        // Leo (120-150°)
      'Kanya',        // Virgo (150-180°)
      'Tula',         // Libra (180-210°)
      'Vrishchika',   // Scorpio (210-240°)
      'Dhanu',        // Sagittarius (240-270°)
      'Makara',       // Capricorn (270-300°)
      'Kumbha',       // Aquarius (300-330°)
      'Meena',        // Pisces (330-360°)
    ];

    // Normalize longitude to 0-360
    double normalized = sunLongitude % 360;
    if (normalized < 0) normalized += 360;

    // Each rasi is 360/12 = 30 degrees
    int rasiIndex = (normalized / 30).floor();
    if (rasiIndex >= 12) rasiIndex = 11;

    return rasis[rasiIndex];
  }

  /// Simplified Julian Day calculation
  /// Note: This is a basic calculation. For production, use a proper library
  static double calculateJulianDay(
    int year,
    int month,
    int day,
    int hour,
    int minute,
    int second,
  ) {
    // Adjust for January and February
    int adjustedMonth = month;
    int adjustedYear = year;
    if (month <= 2) {
      adjustedMonth += 12;
      adjustedYear -= 1;
    }

    // Gregorian calendar adjustment
    int a = adjustedYear ~/ 100;
    int b = 2 - a + (a ~/ 4);

    // Calculate Julian Day Number
    int jdn = (365.25 * (adjustedYear + 4716)).toInt() +
        (30.6001 * (adjustedMonth + 1)).toInt() +
        day +
        b -
        1524;

    // Add fractional day
    double time =
        (hour + minute / 60 + second / 3600) / 24;

    return jdn + time;
  }

  /// Calculate mean sun longitude (simplified)
  /// Based on Julian Day Number
  static double calculateMeanSunLongitude(double jd) {
    // Days since J2000.0 (January 1, 2000)
    double t = jd - 2451545.0;

    // Mean solar longitude (in degrees)
    // Earth travels ~1 degree per day
    double L0 = 280.46646 + 36000.76983 * (t / 36525.0) + 0.0003032 * (t / 36525.0) * (t / 36525.0);

    // Normalize to 0-360
    L0 = L0 % 360;
    if (L0 < 0) L0 += 360;

    return L0;
  }

  /// Calculate mean moon longitude (simplified)
  /// More complex than sun - requires iterative calculations
  static double calculateMeanMoonLongitude(double jd) {
    // Days since J2000.0
    double t = jd - 2451545.0;

    // Mean lunar longitude
    double L = 218.3165 +
        13.17635814 * t +
        0.0006289 * (t * t) +
        0.000001 * (t * t * t);

    // Normalize to 0-360
    L = L % 360;
    if (L < 0) L += 360;

    return L;
  }

  /// Get Nakshatra Pada (quarter) - 1, 2, 3, or 4
  static int getNakshatraPada(double moonLongitude) {
    double normalized = moonLongitude % 360;
    if (normalized < 0) normalized += 360;

    // Get position within nakshatra (0-13.333 degrees)
    double positionInNakshatra = normalized % 13.333;

    // Divide into 4 padas
    if (positionInNakshatra < 3.333) return 1;
    if (positionInNakshatra < 6.666) return 2;
    if (positionInNakshatra < 10.0) return 3;
    return 4;
  }

  /// Calculate birth details - main entry point
  /// Returns map with Rasi, Nakshatra, and Pada
  static Map<String, dynamic> calculateBirthDetails({
    required int year,
    required int month,
    required int day,
    required int hour,
    required int minute,
    required int second,
    required double latitude,
    required double longitude,
    int timeZoneOffset = 5, // IST is UTC+5:30
    int timeZoneMinutes = 30,
  }) {
    try {
      // Adjust for timezone
      int adjustedHour = hour - timeZoneOffset;
      int adjustedMinute = minute - timeZoneMinutes;

      if (adjustedMinute < 0) {
        adjustedMinute += 60;
        adjustedHour -= 1;
      }
      if (adjustedHour < 0) {
        adjustedHour += 24;
        day -= 1;
        if (day < 1) {
          month -= 1;
          if (month < 1) {
            month = 12;
            year -= 1;
          }
          day = getDaysInMonth(month, year);
        }
      }

      // Calculate Julian Day
      double jd = calculateJulianDay(
        year,
        month,
        day,
        adjustedHour,
        adjustedMinute,
        second,
      );

      // Calculate planetary longitudes
      double sunLongitude = calculateMeanSunLongitude(jd);
      double moonLongitude = calculateMeanMoonLongitude(jd);

      // Calculate Rasi and Nakshatra
      String rasi = calculateRasi(sunLongitude);
      String nakshatra = calculateNakshatra(moonLongitude);
      int pada = getNakshatraPada(moonLongitude);

      return {
        'rasi': rasi,
        'nakshatra': nakshatra,
        'pada': pada,
        'sunLongitude': sunLongitude,
        'moonLongitude': moonLongitude,
        'success': true,
      };
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }

  /// Get days in month accounting for leap years
  static int getDaysInMonth(int month, int year) {
    const List<int> daysInMonth = [0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];

    if (month == 2 && isLeapYear(year)) {
      return 29;
    }
    return daysInMonth[month];
  }

  /// Check if year is leap year
  static bool isLeapYear(int year) {
    if (year % 400 == 0) return true;
    if (year % 100 == 0) return false;
    if (year % 4 == 0) return true;
    return false;
  }
}
