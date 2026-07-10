//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ExecuteWorkflowRequest {
  /// Returns a new [ExecuteWorkflowRequest] instance.
  ExecuteWorkflowRequest({
    this.inputs,
    this.enableMonitoring = true,
  });

  /// Input variables for the run, keyed by the workflow's variable names. 
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Map<String, String>? inputs;

  /// Whether to record detailed monitoring events for the run.
  bool enableMonitoring;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ExecuteWorkflowRequest &&
    _deepEquality.equals(other.inputs, inputs) &&
    other.enableMonitoring == enableMonitoring;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (inputs == null ? 0 : inputs!.hashCode) +
    (enableMonitoring.hashCode);

  @override
  String toString() => 'ExecuteWorkflowRequest[inputs=$inputs, enableMonitoring=$enableMonitoring]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.inputs != null) {
      json[r'inputs'] = this.inputs;
    } else {
      json[r'inputs'] = null;
    }
      json[r'enableMonitoring'] = this.enableMonitoring;
    return json;
  }

  /// Returns a new [ExecuteWorkflowRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExecuteWorkflowRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return ExecuteWorkflowRequest(
        inputs: mapCastOfType<String, String>(json, r'inputs'),
        enableMonitoring: mapValueOfType<bool>(json, r'enableMonitoring') ?? true,
      );
    }
    return null;
  }

  static List<ExecuteWorkflowRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ExecuteWorkflowRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExecuteWorkflowRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExecuteWorkflowRequest> mapFromJson(dynamic json) {
    final map = <String, ExecuteWorkflowRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExecuteWorkflowRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExecuteWorkflowRequest-objects as value to a dart map
  static Map<String, List<ExecuteWorkflowRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ExecuteWorkflowRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExecuteWorkflowRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

