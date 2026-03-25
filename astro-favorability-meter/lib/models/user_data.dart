/// User profile and birth data model

class UserData {
  final String name;
  final String rasi; // Zodiac sign (e.g., Makara, Simha)
  final String nakshatra; // Birth star (e.g., Shravana)
  final DateTime dob; // Date of birth
  final String time; // Birth time (HH:MM format)
  final String location; // Birth location

  UserData({
    required this.name,
    required this.rasi,
    required this.nakshatra,
    required this.dob,
    required this.time,
    required this.location,
  });

  /// Get age in years
  int getAge() {
    final today = DateTime.now();
    int age = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      age--;
    }
    return age;
  }

  /// Create copy with modifications
  UserData copyWith({
    String? name,
    String? rasi,
    String? nakshatra,
    DateTime? dob,
    String? time,
    String? location,
  }) {
    return UserData(
      name: name ?? this.name,
      rasi: rasi ?? this.rasi,
      nakshatra: nakshatra ?? this.nakshatra,
      dob: dob ?? this.dob,
      time: time ?? this.time,
      location: location ?? this.location,
    );
  }
}
