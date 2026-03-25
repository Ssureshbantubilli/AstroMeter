import 'package:flutter/material.dart';
import '../models/favorability_result.dart';
import '../models/user_data.dart';

class FavorabilityProvider extends ChangeNotifier {
  late UserData _userData;
  FavorabilityResult? _favorabilityResult;
  bool _isLoading = false;

  FavorabilityProvider() {
    // Initialize with default data
    _userData = UserData(
      name: 'Default User',
      rasi: 'Makara',
      nakshatra: 'Shravana',
      dob: DateTime(2000, 1, 1),
      time: '12:00',
      location: 'Default Location',
    );
    // Calculate initial favorability
    _calculateInitial();
  }

  UserData get userData => _userData;
  FavorabilityResult? get favorabilityResult => _favorabilityResult;
  bool get isLoading => _isLoading;

  /// Initialize with default calculation
  void _calculateInitial() {
    final score = _calculateScore(_userData);
    final status = _getStatus(score);
    _favorabilityResult = FavorabilityResult(
      score: score,
      status: status,
      breakdown: {
        'rasi': _calculateRasiScore(_userData.rasi),
        'nakshatra': _calculateNakshatraScore(_userData.nakshatra),
        'dob': _calculateDobScore(_userData.dob),
        'location': 50,
      },
      calculatedAt: DateTime.now(),
    );
    notifyListeners();
  }

  /// Set user data
  void setUserData(UserData data) {
    _userData = data;
    _calculateInitial();
  }

  /// Calculate favorability based on user data
  Future<void> calculateFavorability() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate calculation delay
      await Future.delayed(const Duration(seconds: 1));

      // Simple favorability calculation based on birth chart
      final score = _calculateScore(_userData!);
      final status = _getStatus(score);

      _favorabilityResult = FavorabilityResult(
        score: score,
        status: status,
        breakdown: {
          'rasi': _calculateRasiScore(_userData!.rasi),
          'nakshatra': _calculateNakshatraScore(_userData!.nakshatra),
          'dob': _calculateDobScore(_userData!.dob),
          'location': 50,
        },
        calculatedAt: DateTime.now(),
      );
    } catch (e) {
      print('Error calculating favorability: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Calculate base score
  int _calculateScore(UserData data) {
    int score = 50;

    // Rasi influence (0-25 points)
    score += _calculateRasiScore(data.rasi);

    // Nakshatra influence (0-25 points)
    score += _calculateNakshatraScore(data.nakshatra);

    // Date of birth influence
    score += _calculateDobScore(data.dob);

    return score.clamp(0, 100);
  }

  int _calculateRasiScore(String rasi) {
    // Auspicious Rasis get higher scores
    final auspiciousRasis = {
      'Makara': 15,
      'Kumbha': 14,
      'Mithuna': 13,
      'Kanya': 13,
      'Tula': 12,
      'Scorpio': 12,
      'Dhanu': 11,
      'Mesha': 10,
      'Vrishabha': 10,
      'Kataka': 9,
      'Simha': 8,
      'Meena': 14,
    };

    return auspiciousRasis[rasi] ?? 10;
  }

  int _calculateNakshatraScore(String nakshatra) {
    // Auspicious Nakshatras
    final auspiciousNakshatras = {
      'Ashvini': 15,
      'Krittika': 14,
      'Rohini': 13,
      'Mrigashirsha': 12,
      'Ardra': 10,
      'Punarvasu': 13,
      'Pushya': 15,
      'Ashlesha': 8,
      'Magha': 12,
      'Purva Phalguni': 11,
      'Uttara Phalguni': 11,
      'Hasta': 13,
      'Chitra': 12,
      'Swati': 10,
      'Vishakha': 11,
      'Anuradha': 14,
      'Jyeshtha': 9,
      'Mula': 10,
      'Purva Ashadha': 11,
      'Uttara Ashadha': 12,
      'Shravana': 15,
      'Dhanishtha': 12,
      'Shatabhisha': 11,
      'Purva Bhadrapada': 10,
      'Uttara Bhadrapada': 11,
      'Revati': 14,
    };

    return auspiciousNakshatras[nakshatra] ?? 10;
  }

  int _calculateDobScore(DateTime dob) {
    // Numerological score based on day of month
    final day = dob.day;
    final month = dob.month;

    // Days 1, 2, 7 are considered auspicious in Numerology
    if (day == 1 || day == 2 || day == 7 || day == 9 || day == 16 || day == 25) {
      return 5;
    }
    return 0;
  }

  String _getStatus(int score) {
    if (score >= 61) return 'Highly Favorable';
    if (score >= 31) return 'Neutral';
    return 'Challenging';
  }

  /// Reset all data
  void reset() {
    _userData = UserData(
      name: 'Default User',
      rasi: 'Makara',
      nakshatra: 'Shravana',
      dob: DateTime(2000, 1, 1),
      time: '12:00',
      location: 'Default Location',
    );
    _favorabilityResult = null;
    _isLoading = false;
    notifyListeners();
  }
}
