import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

/// Validation rule for a parameter.
class ValidationRule {
  final String type;
  final bool required;
  final num? min;
  final num? max;
  final int? minLength;
  final int? maxLength;
  final String? format;
  final List<String>? enumValues;

  const ValidationRule({
    required this.type,
    required this.required,
    this.min,
    this.max,
    this.minLength,
    this.maxLength,
    this.format,
    this.enumValues,
  });
}

/// Exception thrown when parameter validation fails.
class ZipcodesValidationException implements Exception {
  final List<String> errors;

  ZipcodesValidationException(this.errors);

  @override
  String toString() => 'ZipcodesValidationException: ${errors.join("; ")}';
}

/// Format validation patterns.
final _formatPatterns = {
  'email': RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$'),
  'url': RegExp(r'^https?://.+'),
  'ip': RegExp(r'^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$|^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$'),
  'date': RegExp(r'^\d{4}-\d{2}-\d{2}$'),
  'hexColor': RegExp(r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$'),
};

/// Zip Codes Lookup API client.
///
/// For more information, visit: https://apiverve.com/marketplace/zipcodes?utm_source=dart&utm_medium=referral&utm_content=readme
///
/// Parameters:
/// * [zip] (required) - The ZIP or postal code to look up. US: ZIP+4 (64082-1234) and ZIPs that lost their leading zero in a spreadsheet (2134 for 02134) are accepted. Elsewhere, spaces and hyphens are optional (SW1A 1AA or SW1A1AA); a full Canadian, Dutch or Irish code (M5V 3L9, 1012 JS, D02 X285) resolves to its published first part and is flagged approximate [minLength: 3, maxLength: 10]
/// * [country] - Two-letter ISO country code for a postal code outside the US (GB, FR, DE, IN, JP...). Leave it out, or pass US, for the US ZIP lookup [minLength: 2, maxLength: 2]
/// * [distanceTo] - A second ZIP or postal code in the same country; adds a distance object with the straight-line distance between the two centroids [minLength: 3, maxLength: 10]
class ZipcodesClient {
  final String apiKey;
  final String baseUrl;
  final http.Client _httpClient;

  /// Validation rules for parameters.
  static final Map<String, ValidationRule> _validationRules = <String, ValidationRule>{
    'zip': ValidationRule(type: 'string', required: true, minLength: 3, maxLength: 10),
    'country': ValidationRule(type: 'string', required: false, minLength: 2, maxLength: 2),
    'distanceTo': ValidationRule(type: 'string', required: false, minLength: 3, maxLength: 10),
  };

  ZipcodesClient(this.apiKey, {
    this.baseUrl = 'https://api.apiverve.com/v1/zipcodes',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  /// Validates parameters against defined rules.
  /// Throws [ZipcodesValidationException] if validation fails.
  void _validateParams(Map<String, dynamic> params) {
    final errors = <String>[];

    for (final entry in _validationRules.entries) {
      final paramName = entry.key;
      final rule = entry.value;
      final value = params[paramName];

      // Check required
      if (rule.required && (value == null || (value is String && value.isEmpty))) {
        errors.add('Required parameter [$paramName] is missing');
        continue;
      }

      if (value == null) continue;

      // Type-specific validation
      if (rule.type == 'integer' || rule.type == 'number') {
        final numValue = value is num ? value : num.tryParse(value.toString());
        if (numValue == null) {
          errors.add('Parameter [$paramName] must be a valid ${rule.type}');
          continue;
        }
        if (rule.min != null && numValue < rule.min!) {
          errors.add('Parameter [$paramName] must be at least ${rule.min}');
        }
        if (rule.max != null && numValue > rule.max!) {
          errors.add('Parameter [$paramName] must be at most ${rule.max}');
        }
      } else if (rule.type == 'string' && value is String) {
        if (rule.minLength != null && value.length < rule.minLength!) {
          errors.add('Parameter [$paramName] must be at least ${rule.minLength} characters');
        }
        if (rule.maxLength != null && value.length > rule.maxLength!) {
          errors.add('Parameter [$paramName] must be at most ${rule.maxLength} characters');
        }
        if (rule.format != null && _formatPatterns.containsKey(rule.format)) {
          if (!_formatPatterns[rule.format]!.hasMatch(value)) {
            errors.add('Parameter [$paramName] must be a valid ${rule.format}');
          }
        }
      }

      // Enum validation
      if (rule.enumValues != null && rule.enumValues!.isNotEmpty) {
        if (!rule.enumValues!.contains(value.toString())) {
          errors.add('Parameter [$paramName] must be one of: ${rule.enumValues!.join(", ")}');
        }
      }
    }

    if (errors.isNotEmpty) {
      throw ZipcodesValidationException(errors);
    }
  }

  /// Execute a request to the Zip Codes Lookup API.
  ///
  /// Parameters are validated before sending the request.
  Future<ZipcodesResponse> execute(Map<String, dynamic> params) async {
    // Validate parameters
    _validateParams(params);
    if (apiKey.isEmpty) {
      throw ZipcodesException('API key is required. Get your API key at: https://apiverve.com');
    }

    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: params.map((key, value) => MapEntry(key, value.toString())),
      );

      final response = await _httpClient.get(
        uri,
        headers: {
          'x-api-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return ZipcodesResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        throw ZipcodesException('Invalid API key');
      } else if (response.statusCode == 404) {
        throw ZipcodesException('Resource not found');
      } else {
        throw ZipcodesException('API error: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ZipcodesException) rethrow;
      throw ZipcodesException('Request failed: $e');
    }
  }


  /// Close the HTTP client.
  void close() {
    _httpClient.close();
  }
}

/// Exception thrown by the Zip Codes Lookup API client.
class ZipcodesException implements Exception {
  final String message;

  ZipcodesException(this.message);

  @override
  String toString() => 'ZipcodesException: $message';
}
