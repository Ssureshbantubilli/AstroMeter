/// Usage Examples: How to Execute Moon Calculator for Different DOB

import 'package:astro_favorability_meter/services/moon_calculator.dart';

void main() async {
  print('=== Moon Rāśi, Nakṣatra & Pada Calculator ===\n');

  // Example 1: Single person
  print('Example 1: Single Birth Date');
  await calculateForPerson(
    name: 'Person 1',
    dateOfBirth: '1982-11-21',
    timeOfBirth: '21:10:00',
    latitude: 17.6868,
    longitude: 83.2185,
    timezone: '+05:30',
  );

  // Example 2: Different person
  print('\n\nExample 2: Different Birth Date');
  await calculateForPerson(
    name: 'Person 2',
    dateOfBirth: '1995-06-15',
    timeOfBirth: '14:30:00',
    latitude: 28.6139,
    longitude: 77.2090,
    timezone: '+05:30',
  );

  // Example 3: Multiple people
  print('\n\nExample 3: Calculate for Multiple People');
  final people = [
    {
      'name': 'Alice',
      'dob': '1990-03-20',
      'time': '09:15:00',
      'lat': 40.7128,
      'lon': -74.0060,
      'tz': '-05:00',
    },
    {
      'name': 'Bob',
      'dob': '1985-07-10',
      'time': '16:45:00',
      'lat': 51.5074,
      'lon': -0.1278,
      'tz': '+00:00',
    },
    {
      'name': 'Charlie',
      'dob': '1992-12-05',
      'time': '22:30:00',
      'lat': 35.6762,
      'lon': 139.6503,
      'tz': '+09:00',
    },
  ];

  for (final person in people) {
    await calculateForPerson(
      name: person['name'] as String,
      dateOfBirth: person['dob'] as String,
      timeOfBirth: person['time'] as String,
      latitude: double.parse(person['lat'] as String),
      longitude: double.parse(person['lon'] as String),
      timezone: person['tz'] as String,
    );
    print('');
  }

  // Example 4: Loop through multiple dates
  print('\n\nExample 4: Same Person, Different Years');
  final years = ['1980', '1985', '1990', '1995', '2000'];
  for (final year in years) {
    await calculateForPerson(
      name: 'Test Person ($year)',
      dateOfBirth: '$year-06-15',
      timeOfBirth: '12:00:00',
      latitude: 17.6868,
      longitude: 83.2185,
      timezone: '+05:30',
    );
    print('');
  }
}

/// Helper function to calculate and display Moon position
Future<void> calculateForPerson({
  required String name,
  required String dateOfBirth,
  required String timeOfBirth,
  required double latitude,
  required double longitude,
  required String timezone,
}) async {
  try {
    final result = await MoonCalculator.calculateMoonPosition(
      dateOfBirth: dateOfBirth,
      timeOfBirth: timeOfBirth,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
    );

    print('Name: $name');
    print('DOB: $dateOfBirth $timeOfBirth');
    print('Location: ($latitude, $longitude) TZ: $timezone');
    print('Results:');
    print('  Rāśi: ${result.raasi}');
    print('  Nakṣatra: ${result.nakshatra}');
    print('  Pada: ${result.pada}');
    print('  JSON: ${result.toJson()}');
  } catch (e) {
    print('Error for $name: $e');
  }
}
