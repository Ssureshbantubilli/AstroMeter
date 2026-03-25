// Input validation and error handling utilities
import '../models/astro_data.dart';

class ValidationUtils {
  /// Validate Rashi input
  static bool isValidRashi(String rashi) {
    return AstroData.rashis.contains(rashi);
  }

  /// Validate Nakshatra input
  static bool isValidNakshatra(String nakshatra) {
    return AstroData.nakshatras.contains(nakshatra);
  }

  /// Validate Pada input (1-4)
  static bool isValidPada(int pada) {
    return pada >= 1 && pada <= 4;
  }

  /// Sanitize and validate combined input
  static Map<String, dynamic> validateInput({
    required String rashi,
    required String nakshatra,
    required int pada,
  }) {
    final errors = <String>[];

    if (rashi.trim().isEmpty) {
      errors.add('Rashi is required');
    } else if (!isValidRashi(rashi)) {
      errors.add('Invalid Rashi: $rashi');
    }

    if (nakshatra.trim().isEmpty) {
      errors.add('Nakshatra is required');
    } else if (!isValidNakshatra(nakshatra)) {
      errors.add('Invalid Nakshatra: $nakshatra');
    }

    if (!isValidPada(pada)) {
      errors.add('Pada must be between 1 and 4');
    }

    return {'valid': errors.isEmpty, 'errors': errors};
  }

  /// Get user-friendly error message
  static String getErrorMessage(List<String> errors) {
    if (errors.isEmpty) return '';
    if (errors.length == 1) return errors.first;
    return 'Please check:\n${errors.map((e) => '• $e').join('\n')}';
  }
}

class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => message;
}

class ValidationException extends AppException {
  ValidationException(super.message) : super(code: 'VALIDATION_ERROR');
}

class CalculationException extends AppException {
  CalculationException(super.message) : super(code: 'CALCULATION_ERROR');
}
