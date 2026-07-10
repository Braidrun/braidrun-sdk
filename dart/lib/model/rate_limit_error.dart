//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RateLimitError {
  /// Returns a new [RateLimitError] instance.
  RateLimitError({
    required this.error,
    this.window,
    this.limit,
    this.retryAfterSeconds,
  });

  String error;

  /// The rate-limit window (e.g. `1m`).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? window;

  /// The request limit for the window.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? limit;

  /// Seconds to wait before retrying.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? retryAfterSeconds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RateLimitError &&
    other.error == error &&
    other.window == window &&
    other.limit == limit &&
    other.retryAfterSeconds == retryAfterSeconds;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (error.hashCode) +
    (window == null ? 0 : window!.hashCode) +
    (limit == null ? 0 : limit!.hashCode) +
    (retryAfterSeconds == null ? 0 : retryAfterSeconds!.hashCode);

  @override
  String toString() => 'RateLimitError[error=$error, window=$window, limit=$limit, retryAfterSeconds=$retryAfterSeconds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'error'] = this.error;
    if (this.window != null) {
      json[r'window'] = this.window;
    } else {
      json[r'window'] = null;
    }
    if (this.limit != null) {
      json[r'limit'] = this.limit;
    } else {
      json[r'limit'] = null;
    }
    if (this.retryAfterSeconds != null) {
      json[r'retryAfterSeconds'] = this.retryAfterSeconds;
    } else {
      json[r'retryAfterSeconds'] = null;
    }
    return json;
  }

  /// Returns a new [RateLimitError] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RateLimitError? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'error'), 'Required key "RateLimitError[error]" is missing from JSON.');
        assert(json[r'error'] != null, 'Required key "RateLimitError[error]" has a null value in JSON.');
        return true;
      }());

      return RateLimitError(
        error: mapValueOfType<String>(json, r'error')!,
        window: mapValueOfType<String>(json, r'window'),
        limit: mapValueOfType<int>(json, r'limit'),
        retryAfterSeconds: mapValueOfType<int>(json, r'retryAfterSeconds'),
      );
    }
    return null;
  }

  static List<RateLimitError> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RateLimitError>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RateLimitError.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RateLimitError> mapFromJson(dynamic json) {
    final map = <String, RateLimitError>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RateLimitError.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RateLimitError-objects as value to a dart map
  static Map<String, List<RateLimitError>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RateLimitError>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RateLimitError.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'error',
  };
}

