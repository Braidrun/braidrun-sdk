//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ExecutionResponse {
  /// Returns a new [ExecutionResponse] instance.
  ExecutionResponse({
    required this.executionId,
    required this.status,
    required this.workflowId,
    required this.startedAt,
  });

  String executionId;

  String status;

  String workflowId;

  /// Start time (epoch ms).
  int startedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ExecutionResponse &&
    other.executionId == executionId &&
    other.status == status &&
    other.workflowId == workflowId &&
    other.startedAt == startedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (executionId.hashCode) +
    (status.hashCode) +
    (workflowId.hashCode) +
    (startedAt.hashCode);

  @override
  String toString() => 'ExecutionResponse[executionId=$executionId, status=$status, workflowId=$workflowId, startedAt=$startedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'executionId'] = this.executionId;
      json[r'status'] = this.status;
      json[r'workflowId'] = this.workflowId;
      json[r'startedAt'] = this.startedAt;
    return json;
  }

  /// Returns a new [ExecutionResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExecutionResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'executionId'), 'Required key "ExecutionResponse[executionId]" is missing from JSON.');
        assert(json[r'executionId'] != null, 'Required key "ExecutionResponse[executionId]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "ExecutionResponse[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "ExecutionResponse[status]" has a null value in JSON.');
        assert(json.containsKey(r'workflowId'), 'Required key "ExecutionResponse[workflowId]" is missing from JSON.');
        assert(json[r'workflowId'] != null, 'Required key "ExecutionResponse[workflowId]" has a null value in JSON.');
        assert(json.containsKey(r'startedAt'), 'Required key "ExecutionResponse[startedAt]" is missing from JSON.');
        assert(json[r'startedAt'] != null, 'Required key "ExecutionResponse[startedAt]" has a null value in JSON.');
        return true;
      }());

      return ExecutionResponse(
        executionId: mapValueOfType<String>(json, r'executionId')!,
        status: mapValueOfType<String>(json, r'status')!,
        workflowId: mapValueOfType<String>(json, r'workflowId')!,
        startedAt: mapValueOfType<int>(json, r'startedAt')!,
      );
    }
    return null;
  }

  static List<ExecutionResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ExecutionResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExecutionResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExecutionResponse> mapFromJson(dynamic json) {
    final map = <String, ExecutionResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExecutionResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExecutionResponse-objects as value to a dart map
  static Map<String, List<ExecutionResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ExecutionResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExecutionResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'executionId',
    'status',
    'workflowId',
    'startedAt',
  };
}

