# How to Use Moon Calculator for Different DOB

## Basic Usage

```dart
import 'package:astro_favorability_meter/services/moon_calculator.dart';

// Calculate for one person
final result = await MoonCalculator.calculateMoonPosition(
  dateOfBirth: '1982-11-21',      // YYYY-MM-DD
  timeOfBirth: '21:10:00',         // HH:MM:SS (24-hour)
  latitude: 17.6868,               // Decimal degrees
  longitude: 83.2185,              // Decimal degrees
  timezone: '+05:30',              // UTC offset or IANA string
);

print('Rāśi: ${result.raasi}');           // Makara
print('Nakṣatra: ${result.nakshatra}');   // Shravana
print('Pada: ${result.pada}');            // 1-4
```

## Different DOB Examples

### Example 1: Change Only Date
```dart
final result = await MoonCalculator.calculateMoonPosition(
  dateOfBirth: '1995-06-15',    // Different date
  timeOfBirth: '14:30:00',
  latitude: 28.6139,
  longitude: 77.2090,
  timezone: '+05:30',
);
```

### Example 2: Change Date & Time
```dart
final result = await MoonCalculator.calculateMoonPosition(
  dateOfBirth: '2000-12-25',
  timeOfBirth: '09:00:00',      // Different time
  latitude: 40.7128,
  longitude: -74.0060,
  timezone: '-05:00',           // New York timezone
);
```

### Example 3: Different Location
```dart
final result = await MoonCalculator.calculateMoonPosition(
  dateOfBirth: '1990-03-20',
  timeOfBirth: '18:00:00',
  latitude: 51.5074,            // London
  longitude: -0.1278,
  timezone: '+00:00',           // UTC
);
```

## Loop Through Multiple DOBs

```dart
List<Map<String, String>> people = [
  {
    'name': 'Alice',
    'dob': '1990-01-15',
    'time': '10:00:00',
    'lat': '40.7128',
    'lon': '-74.0060',
    'tz': '-05:00',
  },
  {
    'name': 'Bob',
    'dob': '1985-06-20',
    'time': '14:30:00',
    'lat': '51.5074',
    'lon': '-0.1278',
    'tz': '+00:00',
  },
];

for (final person in people) {
  final result = await MoonCalculator.calculateMoonPosition(
    dateOfBirth: person['dob']!,
    timeOfBirth: person['time']!,
    latitude: double.parse(person['lat']!),
    longitude: double.parse(person['lon']!),
    timezone: person['tz']!,
  );
  
  print('${person['name']}: ${result.raasi} - ${result.nakshatra}');
}
```

## In Flutter Widget (async/await)

```dart
class BirthChartWidget extends StatefulWidget {
  @override
  State<BirthChartWidget> createState() => _BirthChartWidgetState();
}

class _BirthChartWidgetState extends State<BirthChartWidget> {
  MoonLunarData? moonData;
  bool isLoading = false;

  Future<void> calculateMoon() async {
    setState(() => isLoading = true);
    
    try {
      final result = await MoonCalculator.calculateMoonPosition(
        dateOfBirth: '1982-11-21',
        timeOfBirth: '21:10:00',
        latitude: 17.6868,
        longitude: 83.2185,
        timezone: '+05:30',
      );
      
      setState(() => moonData = result);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: calculateMoon,
          child: Text('Calculate Moon Position'),
        ),
        if (isLoading) CircularProgressIndicator(),
        if (moonData != null)
          Column(
            children: [
              Text('Rāśi: ${moonData!.raasi}'),
              Text('Nakṣatra: ${moonData!.nakshatra}'),
              Text('Pada: ${moonData!.pada}'),
            ],
          ),
      ],
    );
  }
}
```

## Timezone Format

### UTC Offset (Recommended)
```dart
timezone: '+05:30'    // India Standard Time
timezone: '-05:00'    // Eastern Standard Time
timezone: '+09:00'    // Japan Standard Time
timezone: '+00:00'    // UTC/GMT
```

### IANA Format (Alternative)
```dart
timezone: 'Asia/Kolkata'
timezone: 'America/New_York'
timezone: 'Europe/London'
timezone: 'Asia/Tokyo'
```

## Common Locations (Latitude, Longitude)

| City | Latitude | Longitude |
|------|----------|-----------|
| New York | 40.7128 | -74.0060 |
| London | 51.5074 | -0.1278 |
| Tokyo | 35.6762 | 139.6503 |
| Delhi | 28.6139 | 77.2090 |
| Mumbai | 19.0760 | 72.8855 |
| Sydney | -33.8688 | 151.2093 |

## Error Handling

```dart
try {
  final result = await MoonCalculator.calculateMoonPosition(
    dateOfBirth: '1982-11-21',
    timeOfBirth: '21:10:00',
    latitude: 17.6868,
    longitude: 83.2185,
    timezone: '+05:30',
  );
  print('Success: ${result.raasi}');
} on ArgumentError catch (e) {
  print('Invalid input: $e');
} catch (e) {
  print('Error: $e');
}
```

## Get JSON Output

```dart
final result = await MoonCalculator.calculateMoonPosition(...);

// Convert to JSON
final json = result.toJson();
// Output: {
//   'raasi': 'Makara',
//   'nakshatra': 'Shravana',
//   'pada': 1
// }

// Convert to string
final jsonString = jsonEncode(json);
```

## Quick Test

Run this in your terminal:
```bash
cd /Users/sureshbantubilli/AstroMeter/astro-favorability-meter
flutter test test/moon_calculator_test.dart
```

## See Also

- `lib/services/moon_calculator.dart` - Core calculator code
- `test/moon_calculator_test.dart` - Test examples
- `lib/examples/moon_calculator_usage.dart` - Full usage examples
