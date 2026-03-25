/// Centralized display names for Rashi and Nakshatra
/// Maps internal identifiers to Sanskrit/Indian names for UI display
class DisplayNames {
  /// Rashi display name mapping
  /// Keys are internal identifiers, values are Sanskrit display names
  static const Map<String, String> rashiDisplayNames = {
    'Aries': 'Mesha',
    'Taurus': 'Vrishabha',
    'Gemini': 'Mithuna',
    'Cancer': 'Karka',
    'Leo': 'Simha',
    'Virgo': 'Kanya',
    'Libra': 'Tula',
    'Scorpio': 'Vrischika',
    'Sagittarius': 'Dhanu',
    'Capricorn': 'Makara',
    'Aquarius': 'Kumbha',
    'Pisces': 'Meena',
  };

  /// Nakshatra display name mapping
  /// Some Nakshatras already have correct Sanskrit names, but this provides consistency
  static const Map<String, String> nakshatraDisplayNames = {
    'Ashwini': 'Ashwini',
    'Bharani': 'Bharani',
    'Krittika': 'Krittika',
    'Rohini': 'Rohini',
    'Mrigashirsha': 'Mrigashira',
    'Ardra': 'Ardra',
    'Punarvasu': 'Punarvasu',
    'Pushya': 'Pushya',
    'Ashlesha': 'Ashlesha',
    'Magha': 'Magha',
    'Purva Phalguni': 'Purva Phalguni',
    'Uttara Phalguni': 'Uttara Phalguni',
    'Hasta': 'Hasta',
    'Chitra': 'Chitra',
    'Swati': 'Swati',
    'Vishakha': 'Vishakha',
    'Anuradha': 'Anuradha',
    'Jyeshtha': 'Jyeshtha',
    'Mula': 'Mula',
    'Purva Ashadha': 'Purva Ashadha',
    'Uttara Ashadha': 'Uttara Ashadha',
    'Shravana': 'Shravana',
    'Dhanishta': 'Dhanishta',
    'Shatabhisha': 'Shatabhisha',
    'Purva Bhadrapada': 'Purva Bhadrapada',
    'Uttara Bhadrapada': 'Uttara Bhadrapada',
    'Revati': 'Revati',
  };

  /// Get display name for a Rashi
  static String getRashiDisplayName(String rashiKey) {
    return rashiDisplayNames[rashiKey] ?? rashiKey;
  }

  /// Get display name for a Nakshatra
  static String getNakshatraDisplayName(String nakshatraKey) {
    return nakshatraDisplayNames[nakshatraKey] ?? nakshatraKey;
  }
}
