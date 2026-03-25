import 'lib/services/moon_calculator.dart';

void main() async {
  print('=== Testing Multiple Dates of Birth ===\n');

  // Test different dates
  final testCases = [
    ('1982-11-21', '21:10:00', 17.6868, 83.2185, '+05:30', 'Original Test'),
    ('1995-06-15', '14:30:00', 28.6139, 77.2090, '+05:30', 'Person 2'),
    ('2000-01-01', '00:00:00', 0.0, 0.0, '+00:00', 'Y2K Equator'),
    ('1990-12-25', '12:00:00', 40.7128, -74.0060, '-05:00', 'NYC Christmas'),
  ];

  for (final (dob, time, lat, lon, tz, desc) in testCases) {
    try {
      final result = await MoonCalculator.calculateMoonPosition(
        dateOfBirth: dob,
        timeOfBirth: time,
        latitude: lat,
        longitude: lon,
        timezone: tz,
      );
      
      print('$desc:');
      print('  DOB: $dob $time');
      print('  Rāśi: ${result.raasi}');
      print('  Nakṣatra: ${result.nakshatra}');
      print('  Pada: ${result.pada}');
      print('');
    } catch (e) {
      print('ERROR ($desc): $e\n');
    }
  }
}
