//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CancelExecutionResponse {
  /// Returns a new [CancelExecutionResponse] instance.
  CancelExecutionResponse({
    required this.ok,
    required this.executionId,
  });

  bool ok;

  String executionId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CancelExecutionResponse &&
    other.ok == ok &&
    other.executionId == executionId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (executionId.hashCode);

  @override
  String toString() => 'CancelExecutionResponse[ok=$ok, executionId=$executionId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'executionId'] = this.executionId;
    return json;
  }

  /// Returns a new [CancelExecutionResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CancelExecutionResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'ok'), 'Required key "CancelExecutionResponse[ok]" is missing from JSON.');
        assert(json[r'ok'] != null, 'Required key "CancelExecutionResponse[ok]" has a null value in JSON.');
        assert(json.containsKey(r'executionId'), 'Required key "CancelExecutionResponse[executionId]" is missing from JSON.');
        assert(json[r'executionId'] != null, 'Required key "CancelExecutionResponse[executionId]" has a null value in JSON.');
        return true;
      }());

      return CancelExecutionResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        executionId: mapValueOfType<String>(json, r'executionId')!,
      );
    }
    return null;
  }

  static List<CancelExecutionResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CancelExecutionResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CancelExecutionResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CancelExecutionResponse> mapFromJson(dynamic json) {
    final map = <String, CancelExecutionResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CancelExecutionResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CancelExecutionResponse-objects as value to a dart map
  static Map<String, List<CancelExecutionResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CancelExecutionResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CancelExecutionResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'executionId',
  };
}

