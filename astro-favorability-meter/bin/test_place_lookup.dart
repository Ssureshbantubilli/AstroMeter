import 'dart:convert';
import 'package:http/http.dart' as http;
import '../lib/services/moon_calculator.dart';

/// Fetch latitude and longitude from place name
Future<Map<String, dynamic>?> getCoordinatesFromPlace(String placeName) async {
  try {
    final encodedPlace = Uri.encodeComponent(placeName);
    final url =
        'https://nominatim.openstreetmap.org/search?q=$encodedPlace&format=json&limit=1';

    final response = await http.get(Uri.parse(url)).timeout(
          const Duration(seconds: 10),
          onTimeout: () => http.Response('timeout', 408),
        );

    if (response.statusCode == 200) {
      final results = jsonDecode(response.body) as List;
      if (results.isNotEmpty) {
        final first = results.first as Map<String, dynamic>;
        return {
          'lat': double.parse(first['lat'].toString()),
          'lon': double.parse(first['lon'].toString()),
          'display_name': first['display_name'] ?? placeName,
        };
      }
    }
    return null;
  } catch (e) {
    print('Error: $e');
    return null;
  }
}

void main() async {
  print('\n╔════════════════════════════════════════════════════╗');
  print('║      Place Lookup & Moon Calculator Demo          ║');
  print('╚════════════════════════════════════════════════════╝\n');

  // Test places
  final places = [
    {'place': 'Hyderabad, India', 'dob': '1982-11-21', 'time': '21:10:00'},
    {'place': 'New York, USA', 'dob': '1990-12-25', 'time': '12:00:00'},
    {'place': 'London, UK', 'dob': '1995-06-15', 'time': '14:30:00'},
    {'place': 'Tokyo, Japan', 'dob': '2000-01-01', 'time': '00:00:00'},
  ];

  for (final test in places) {
    try {
      print('📍 Looking up: ${test['place']}');
      final coords = await getCoordinatesFromPlace(test['place'] as String);

      if (coords == null) {
        print('   ❌ Location not found\n');
        continue;
      }

      print('   ✓ ${coords['display_name']}');
      print('   Coordinates: (${coords['lat']}, ${coords['lon']})');

      // Calculate moon position
      final result = await MoonCalculator.calculateMoonPosition(
        dateOfBirth: test['dob'] as String,
        timeOfBirth: test['time'] as String,
        latitude: coords['lat'] as double,
        longitude: coords['lon'] as double,
        timezone: '+00:00', // Using UTC for simplicity
      );

      print('   🌙 Rāśi: ${result.raasi}');
      print('   ⭐ Nakṣatra: ${result.nakshatra}');
      print('   📍 Pada: ${result.pada}');
      print('');
    } catch (e) {
      print('   ❌ Error: $e\n');
    }
  }
}
