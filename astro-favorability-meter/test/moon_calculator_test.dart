import 'package:flutter_test/flutter_test.dart';
import 'package:astro_favorability_meter/services/moon_calculator.dart';

void main() {
  group('MoonCalculator - Simple Tests', () {
    test('Calculate Moon position for 1982-11-21', () async {
      final result = await MoonCalculator.calculateMoonPosition(
        dateOfBirth: '1982-11-21',
        timeOfBirth: '21:10:00',
        latitude: 17.6868,
        longitude: 83.2185,
        timezone: '+05:30',
      );

      print('Result: ${result.toString()}');
      print('Rāśi: ${result.raasi}');
      print('Nakṣatra: ${result.nakshatra}');
      print('Pada: ${result.pada}');

      expect(result.raasi, isNotEmpty);
      expect(result.nakshatra, isNotEmpty);
      expect(result.pada, greaterThanOrEqualTo(1));
      expect(result.pada, lessThanOrEqualTo(4));
    });

    test('JSON serialization', () async {
      final result = await MoonCalculator.calculateMoonPosition(
        dateOfBirth: '2023-06-15',
        timeOfBirth: '12:00:00',
        latitude: 40.0,
        longitude: -74.0,
        timezone: '+00:00',
      );

      final json = result.toJson();
      expect(json['raasi'], isNotEmpty);
      expect(json['nakshatra'], isNotEmpty);
      expect(json['pada'], isNotNull);
    });

    test('Different dates produce valid results', () async {
      final dates = [
        ('2000-01-01', '00:00:00'),
        ('2010-06-15', '12:30:45'),
        ('1990-12-25', '18:45:30'),
      ];

      for (final (date, time) in dates) {
        final result = await MoonCalculator.calculateMoonPosition(
          dateOfBirth: date,
          timeOfBirth: time,
          latitude: 0.0,
          longitude: 0.0,
          timezone: '+00:00',
        );

        expect(result.raasi, isNotEmpty);
        expect(result.nakshatra, isNotEmpty);
        expect(result.pada, greaterThanOrEqualTo(1));
        expect(result.pada, lessThanOrEqualTo(4));
      }
    });
  });
}
