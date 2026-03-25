import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../lib/services/moon_calculator.dart';

void main() async {
  print('\n╔═══════════════════════════════════════════════════════════════════════╗');
  print('║                                                                       ║');
  print('║      ✨ VEDIC ASTROLOGY - MOON RĀŚI, NAKṢATRA & PADA CALCULATOR ✨   ║');
  print('║                                                                       ║');
  print('║            Ancient Wisdom. Modern Precision. Timeless Beauty.        ║');
  print('║                                                                       ║');
  print('╚═══════════════════════════════════════════════════════════════════════╝\n');

  while (true) {
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('  📍 OPTIONS'.padRight(75, ' '));
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('  1️⃣  🌙 Calculate for one person');
    print('  2️⃣  👥 Calculate for multiple people');
    print('  3️⃣  🚪 Exit');
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('');
    
    stdout.write('  ➤ Choose option (1-3): ');
    final choice = stdin.readLineSync()?.trim();

    if (choice == '1') {
      await calculateSinglePerson();
    } else if (choice == '2') {
      await calculateMultiplePeople();
    } else if (choice == '3') {
      print('\n╔═══════════════════════════════════════════════════════════════════════╗');
      print('║                  🙏 Namaste! Thank you for using AstroMeter 🙏        ║');
      print('╚═══════════════════════════════════════════════════════════════════════╝\n');
      break;
    } else {
      print('  ❌ Invalid option. Please try again.\n');
    }
  }
}

Future<void> calculateSinglePerson() async {
  print('\n┌─────────────────────────────────────────────────────────────────────┐');
  print('│  📝 ENTER YOUR BIRTH DETAILS                                       │');
  print('└─────────────────────────────────────────────────────────────────────┘\n');

  // Get date of birth
  stdout.write('  📅 Date of Birth (YYYY-MM-DD): ');
  final dob = stdin.readLineSync()?.trim() ?? '';
  if (dob.isEmpty) {
    print('  ❌ Invalid input!\n');
    return;
  }

  // Get time of birth
  stdout.write('  🕐 Time of Birth (HH:MM:SS, 24-hour): ');
  final time = stdin.readLineSync()?.trim() ?? '';
  if (time.isEmpty) {
    print('  ❌ Invalid input!\n');
    return;
  }

  // Get location method
  print('');
  print('  📍 Location Entry Method:');
  print('     1️⃣  Enter place name (auto-fetch coordinates)');
  print('     2️⃣  Enter coordinates manually');
  stdout.write('  ➤ Choose (1 or 2): ');
  final locMethod = stdin.readLineSync()?.trim() ?? '';

  double? latitude;
  double? longitude;
  String locationName = '';

  if (locMethod == '1') {
    // Get place name
    stdout.write('  🌍 Enter place name (city, country): ');
    locationName = stdin.readLineSync()?.trim() ?? '';
    if (locationName.isEmpty) {
      print('  ❌ Invalid input!\n');
      return;
    }

    // Fetch coordinates
    print('  ⏳ Fetching coordinates for "$locationName"...');
    final coords = await getCoordinatesFromPlace(locationName);
    if (coords == null) {
      print('  ❌ Could not find location. Please try again.\n');
      return;
    }
    latitude = coords['lat'];
    longitude = coords['lon'];
    print('  ✅ Found: ${coords['display_name']}\n');
  } else if (locMethod == '2') {
    // Get latitude manually
    stdout.write('  🧭 Latitude (decimal degrees, -90 to +90): ');
    final latStr = stdin.readLineSync()?.trim() ?? '';
    latitude = double.tryParse(latStr);
    if (latitude == null || latitude < -90 || latitude > 90) {
      print('  ❌ Invalid latitude!\n');
      return;
    }

    // Get longitude manually
    stdout.write('  🧭 Longitude (decimal degrees, -180 to +180): ');
    final lonStr = stdin.readLineSync()?.trim() ?? '';
    longitude = double.tryParse(lonStr);
    if (longitude == null || longitude < -180 || longitude > 180) {
      print('  ❌ Invalid longitude!\n');
      return;
    }
  } else {
    print('  ❌ Invalid option!\n');
    return;
  }

  // Get timezone
  print('');
  print('  ⏰ Timezone Reference:');
  print('     +05:30 (India), -05:00 (NYC), +00:00 (UTC), +09:00 (Tokyo)');
  stdout.write('  ➤ Timezone (UTC offset like +05:30): ');
  var timezone = stdin.readLineSync()?.trim() ?? '';
  
  // Map common timezone names to UTC offsets
  final timezoneMap = {
    'India': '+05:30',
    'IST': '+05:30',
    'NYC': '-05:00',
    'EST': '-05:00',
    'EDT': '-04:00',
    'London': '+00:00',
    'GMT': '+00:00',
    'UTC': '+00:00',
    'Tokyo': '+09:00',
    'JST': '+09:00',
    'Sydney': '+10:00',
    'AEST': '+10:00',
  };
  
  // Replace timezone name with offset if it's a known timezone
  if (timezoneMap.containsKey(timezone)) {
    timezone = timezoneMap[timezone]!;
  }
  
  // Validate timezone format
  if (!timezone.startsWith('+') && !timezone.startsWith('-')) {
    print('  ❌ Invalid timezone format! Use +HH:MM or -HH:MM format.\n');
    return;
  }
  if (timezone.isEmpty) {
    print('  ❌ Invalid input!\n');
    return;
  }

  // Calculate
  try {
    print('\n  ⏳ Calculating your Vedic moon chart...\n');
    final result = await MoonCalculator.calculateMoonPosition(
      dateOfBirth: dob,
      timeOfBirth: time,
      latitude: latitude!,
      longitude: longitude!,
      timezone: timezone,
    );

    // Raasi symbol map
    final rasiSymbols = {
      'Mesha': '♈', 'Vrishabha': '♉', 'Mithuna': '♊', 'Karka': '♋',
      'Simha': '♌', 'Kanya': '♍', 'Tula': '♎', 'Vrischika': '♏',
      'Dhanu': '♐', 'Makara': '♑', 'Kumbha': '♒', 'Meena': '♓'
    };
    
    final rasiSymbol = rasiSymbols[result.raasi] ?? '●';

    // Display results
    print('╔═══════════════════════════════════════════════════════════════════════╗');
    print('║                   🌙 YOUR VEDIC MOON CHART 🌙                        ║');
    print('╚═══════════════════════════════════════════════════════════════════════╝\n');
    
    print('  📋 Birth Information:');
    print('     Date & Time: $dob $time');
    print('     Location:    ($latitude°, $longitude°)');
    print('     Timezone:    $timezone\n');
    
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    
    print('  ★ RĀŚI (Moon Sign):');
    print('     $rasiSymbol  ${result.raasi.padRight(20)} ⭐\n');
    
    print('  ⭐ NAKṢATRA (Lunar Mansion):');
    print('     ${result.nakshatra.padRight(20)} 🌟\n');
    
    print('  🔹 PADA (Quarter):');
    print('     ${result.pada}/4\n');
    
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    print('  📊 Raw Data: ${result.toJson()}');
    print('');
  } catch (e) {
    print('  ❌ Error: $e\n');
  }
}

Future<void> calculateMultiplePeople() async {
  print('\n┌─────────────────────────────────────────────────────────────────────┐');
  print('│  👥 CALCULATE FOR MULTIPLE PEOPLE                                  │');
  print('└─────────────────────────────────────────────────────────────────────┘\n');

  stdout.write('  ➤ How many people? ');
  final countStr = stdin.readLineSync()?.trim() ?? '';
  int? count = int.tryParse(countStr);
  if (count == null || count <= 0) {
    print('  ❌ Invalid number!\n');
    return;
  }

  print('');
  final results = <Map<String, String>>[];

  for (int i = 1; i <= count; i++) {
    print('  👤 Person $i:');

    stdout.write('     Name: ');
    final name = stdin.readLineSync()?.trim() ?? 'Person $i';

    stdout.write('     📅 DOB (YYYY-MM-DD): ');
    final dob = stdin.readLineSync()?.trim() ?? '';

    stdout.write('     🕐 Time (HH:MM:SS): ');
    final time = stdin.readLineSync()?.trim() ?? '';

    stdout.write('     📍 Location method (1=place name, 2=coordinates): ');
    final locMethod = stdin.readLineSync()?.trim() ?? '';

    double? lat;
    double? lon;

    if (locMethod == '1') {
      stdout.write('     🌍 Place name: ');
      final placeName = stdin.readLineSync()?.trim() ?? '';
      if (placeName.isNotEmpty) {
        print('     ⏳ Fetching coordinates...');
        final coords = await getCoordinatesFromPlace(placeName);
        if (coords != null) {
          lat = coords['lat'];
          lon = coords['lon'];
          print('     ✅ ${coords['display_name']}');
        }
      }
    } else {
      stdout.write('     🧭 Latitude: ');
      final latStr = stdin.readLineSync()?.trim() ?? '';
      lat = double.tryParse(latStr);

      stdout.write('     🧭 Longitude: ');
      final lonStr = stdin.readLineSync()?.trim() ?? '';
      lon = double.tryParse(lonStr);
    }

    stdout.write('     ⏰ Timezone: ');
    final tz = stdin.readLineSync()?.trim() ?? '';

    if (dob.isEmpty || time.isEmpty || lat == null || lon == null || tz.isEmpty) {
      print('     ❌ Skipped (invalid input)\n');
      continue;
    }

    try {
      final result = await MoonCalculator.calculateMoonPosition(
        dateOfBirth: dob,
        timeOfBirth: time,
        latitude: lat,
        longitude: lon,
        timezone: tz,
      );

      results.add({
        'name': name,
        'dob': '$dob $time',
        'raasi': result.raasi,
        'nakshatra': result.nakshatra,
        'pada': '${result.pada}',
      });

      print('     ✅ Done\n');
    } catch (e) {
      print('     ❌ Error: $e\n');
    }
  }

  // Display all results
  if (results.isNotEmpty) {
    print('\n╔═══════════════════════════════════════════════════════════════════════╗');
    print('║                    ⭐ SUMMARY OF RESULTS ⭐                           ║');
    print('╚═══════════════════════════════════════════════════════════════════════╝\n');

    int count = 1;
    for (final r in results) {
      print('  ✨ ${r['name']}');
      print('     📅 DOB       : ${r['dob']}');
      print('     ★ Rāśi      : ${r['raasi']}');
      print('     ⭐ Nakṣatra  : ${r['nakshatra']}');
      print('     🔹 Pada      : ${r['pada']}/4');
      if (count < results.length) {
        print('     ' + '─' * 65);
      }
      print('');
      count++;
    }
  }
}

/// Fetch latitude and longitude from place name using OpenStreetMap Nominatim API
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
    print('Error fetching coordinates: $e');
    return null;
  }
}
