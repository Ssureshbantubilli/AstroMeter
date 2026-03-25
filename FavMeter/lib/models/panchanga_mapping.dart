// Centralized Panchanga mapping: Rashi → Nakshatra → Pada
// Classical order following Vedic tradition
// Each nakshatra has valid pada numbers (1-4)

class NakshatraInfo {
  final String name;
  final List<int> validPadas; // Valid pada numbers (1-4)

  const NakshatraInfo({required this.name, required this.validPadas});
}

class RashiNakshatraMapping {
  // Static mapping: Rashi name → List of Nakshatras with valid Padas
  static const Map<String, List<NakshatraInfo>> mapping = {
    'Aries': [
      NakshatraInfo(name: 'Ashwini', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Bharani', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Krittika', validPadas: [1]),
    ],
    'Taurus': [
      NakshatraInfo(name: 'Krittika', validPadas: [2, 3, 4]),
      NakshatraInfo(name: 'Rohini', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Mrigashirsha', validPadas: [1, 2]),
    ],
    'Gemini': [
      NakshatraInfo(name: 'Mrigashirsha', validPadas: [3, 4]),
      NakshatraInfo(name: 'Ardra', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Punarvasu', validPadas: [1, 2, 3]),
    ],
    'Cancer': [
      NakshatraInfo(name: 'Punarvasu', validPadas: [4]),
      NakshatraInfo(name: 'Pushya', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Ashlesha', validPadas: [1, 2, 3, 4]),
    ],
    'Leo': [
      NakshatraInfo(name: 'Magha', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Purva Phalguni', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Uttara Phalguni', validPadas: [1]),
    ],
    'Virgo': [
      NakshatraInfo(name: 'Uttara Phalguni', validPadas: [2, 3, 4]),
      NakshatraInfo(name: 'Hasta', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Chitra', validPadas: [1, 2]),
    ],
    'Libra': [
      NakshatraInfo(name: 'Chitra', validPadas: [3, 4]),
      NakshatraInfo(name: 'Swati', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Vishakha', validPadas: [1, 2, 3]),
    ],
    'Scorpio': [
      NakshatraInfo(name: 'Vishakha', validPadas: [4]),
      NakshatraInfo(name: 'Anuradha', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Jyeshtha', validPadas: [1, 2, 3, 4]),
    ],
    'Sagittarius': [
      NakshatraInfo(name: 'Mula', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Purva Ashadha', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Uttara Ashadha', validPadas: [1]),
    ],
    'Capricorn': [
      NakshatraInfo(name: 'Uttara Ashadha', validPadas: [2, 3, 4]),
      NakshatraInfo(name: 'Shravana', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Dhanishta', validPadas: [1, 2]),
    ],
    'Aquarius': [
      NakshatraInfo(name: 'Dhanishta', validPadas: [3, 4]),
      NakshatraInfo(name: 'Shatabhisha', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Purva Bhadrapada', validPadas: [1, 2, 3]),
    ],
    'Pisces': [
      NakshatraInfo(name: 'Purva Bhadrapada', validPadas: [4]),
      NakshatraInfo(name: 'Uttara Bhadrapada', validPadas: [1, 2, 3, 4]),
      NakshatraInfo(name: 'Revati', validPadas: [1, 2, 3, 4]),
    ],
  };

  /// Get all Rashis in order
  static List<String> get allRashis => mapping.keys.toList();

  /// Get Nakshatras for a specific Rashi
  static List<String> getNakshatrasForRashi(String rashi) {
    return mapping[rashi]?.map((n) => n.name).toList() ?? [];
  }

  /// Get valid Padas for a Nakshatra within a Rashi
  static List<int> getPadasForNakshatra(String rashi, String nakshatra) {
    final nakshatras = mapping[rashi];
    if (nakshatras == null) return [];

    final nakshatraInfo = nakshatras.firstWhere(
      (n) => n.name == nakshatra,
      orElse: () => const NakshatraInfo(name: '', validPadas: []),
    );

    return nakshatraInfo.validPadas;
  }

  /// Check if a Nakshatra belongs to a Rashi
  static bool isValidNakshatraForRashi(String rashi, String nakshatra) {
    return getNakshatrasForRashi(rashi).contains(nakshatra);
  }

  /// Check if a Pada is valid for a Nakshatra in a Rashi
  static bool isValidPadaForNakshatra(
    String rashi,
    String nakshatra,
    int pada,
  ) {
    return getPadasForNakshatra(rashi, nakshatra).contains(pada);
  }
}
