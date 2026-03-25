import '../lib/services/moon_calculator.dart';

void main() async {
  print('\n╔════════════════════════════════════════════════════╗');
  print('║  Moon Rāśi, Nakṣatra & Pada Calculator - Demo     ║');
  print('╚════════════════════════════════════════════════════╝\n');

  // Test cases
  final testCases = [
    {
      'name': '1982-11-21 (Original Test)',
      'dob': '1982-11-21',
      'time': '21:10:00',
      'lat': 17.6868,
      'lon': 83.2185,
      'tz': '+05:30',
    },
    {
      'name': '1995-06-15 (Different Location)',
      'dob': '1995-06-15',
      'time': '14:30:00',
      'lat': 28.6139,
      'lon': 77.2090,
      'tz': '+05:30',
    },
    {
      'name': '2000-01-01 (Y2K UTC)',
      'dob': '2000-01-01',
      'time': '00:00:00',
      'lat': 0.0,
      'lon': 0.0,
      'tz': '+00:00',
    },
    {
      'name': '1990-12-25 (NYC)',
      'dob': '1990-12-25',
      'time': '12:00:00',
      'lat': 40.7128,
      'lon': -74.0060,
      'tz': '-05:00',
    },
  ];

  for (final test in testCases) {
    try {
      print('📍 ${test['name']}');
      print('   DOB: ${test['dob']} ${test['time']}');
      print('   Location: (${test['lat']}, ${test['lon']}), TZ: ${test['tz']}');

      final result = await MoonCalculator.calculateMoonPosition(
        dateOfBirth: test['dob'] as String,
        timeOfBirth: test['time'] as String,
        latitude: test['lat'] as double,
        longitude: test['lon'] as double,
        timezone: test['tz'] as String,
      );

      print('   ✓ Rāśi: ${result.raasi}');
      print('   ✓ Nakṣatra: ${result.nakshatra}');
      print('   ✓ Pada: ${result.pada}');
      print('');
    } catch (e) {
      print('   ❌ Error: $e\n');
    }
  }
}
