//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ExecutionResult {
  /// Returns a new [ExecutionResult] instance.
  ExecutionResult({
    required this.executionId,
    required this.status,
    required this.workflowId,
    this.stepResults = const {},
    required this.startedAt,
    this.completedAt,
    this.duration,
    this.error,
    this.recoveredFailureSteps = const [],
    this.debugState,
  });

  String executionId;

  ExecutionStatusEnum status;

  String workflowId;

  Map<String, StepResult> stepResults;

  int startedAt;

  int? completedAt;

  /// Total run duration in milliseconds.
  int? duration;

  String? error;

  List<String> recoveredFailureSteps;

  /// An arbitrary JSON object.
  Map<String, Object>? debugState;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ExecutionResult &&
    other.executionId == executionId &&
    other.status == status &&
    other.workflowId == workflowId &&
    _deepEquality.equals(other.stepResults, stepResults) &&
    other.startedAt == startedAt &&
    other.completedAt == completedAt &&
    other.duration == duration &&
    other.error == error &&
    _deepEquality.equals(other.recoveredFailureSteps, recoveredFailureSteps) &&
    _deepEquality.equals(other.debugState, debugState);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (executionId.hashCode) +
    (status.hashCode) +
    (workflowId.hashCode) +
    (stepResults.hashCode) +
    (startedAt.hashCode) +
    (completedAt == null ? 0 : completedAt!.hashCode) +
    (duration == null ? 0 : duration!.hashCode) +
    (error == null ? 0 : error!.hashCode) +
    (recoveredFailureSteps.hashCode) +
    (debugState == null ? 0 : debugState!.hashCode);

  @override
  String toString() => 'ExecutionResult[executionId=$executionId, status=$status, workflowId=$workflowId, stepResults=$stepResults, startedAt=$startedAt, completedAt=$completedAt, duration=$duration, error=$error, recoveredFailureSteps=$recoveredFailureSteps, debugState=$debugState]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'executionId'] = this.executionId;
      json[r'status'] = this.status;
      json[r'workflowId'] = this.workflowId;
      json[r'stepResults'] = this.stepResults;
      json[r'startedAt'] = this.startedAt;
    if (this.completedAt != null) {
      json[r'completedAt'] = this.completedAt;
    } else {
      json[r'completedAt'] = null;
    }
    if (this.duration != null) {
      json[r'duration'] = this.duration;
    } else {
      json[r'duration'] = null;
    }
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
      json[r'recoveredFailureSteps'] = this.recoveredFailureSteps;
    if (this.debugState != null) {
      json[r'debugState'] = this.debugState;
    } else {
      json[r'debugState'] = null;
    }
    return json;
  }

  /// Returns a new [ExecutionResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExecutionResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'executionId'), 'Required key "ExecutionResult[executionId]" is missing from JSON.');
        assert(json[r'executionId'] != null, 'Required key "ExecutionResult[executionId]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "ExecutionResult[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "ExecutionResult[status]" has a null value in JSON.');
        assert(json.containsKey(r'workflowId'), 'Required key "ExecutionResult[workflowId]" is missing from JSON.');
        assert(json[r'workflowId'] != null, 'Required key "ExecutionResult[workflowId]" has a null value in JSON.');
        assert(json.containsKey(r'startedAt'), 'Required key "ExecutionResult[startedAt]" is missing from JSON.');
        assert(json[r'startedAt'] != null, 'Required key "ExecutionResult[startedAt]" has a null value in JSON.');
        return true;
      }());

      return ExecutionResult(
        executionId: mapValueOfType<String>(json, r'executionId')!,
        status: ExecutionStatusEnum.fromJson(json[r'status'])!,
        workflowId: mapValueOfType<String>(json, r'workflowId')!,
        stepResults: StepResult.mapFromJson(json[r'stepResults']),
        startedAt: mapValueOfType<int>(json, r'startedAt')!,
        completedAt: mapValueOfType<int>(json, r'completedAt'),
        duration: mapValueOfType<int>(json, r'duration'),
        error: mapValueOfType<String>(json, r'error'),
        recoveredFailureSteps: json[r'recoveredFailureSteps'] is Iterable
            ? (json[r'recoveredFailureSteps'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        debugState: mapCastOfType<String, Object>(json, r'debugState'),
      );
    }
    return null;
  }

  static List<ExecutionResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ExecutionResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExecutionResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExecutionResult> mapFromJson(dynamic json) {
    final map = <String, ExecutionResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExecutionResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExecutionResult-objects as value to a dart map
  static Map<String, List<ExecutionResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ExecutionResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExecutionResult.listFromJson(entry.value, growable: growable,);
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

