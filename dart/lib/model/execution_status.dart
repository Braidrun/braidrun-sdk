//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ExecutionStatus {
  /// Returns a new [ExecutionStatus] instance.
  ExecutionStatus({
    required this.executionId,
    required this.status,
    required this.workflowId,
    this.currentStep,
    this.completedSteps,
    this.totalSteps,
    this.progress,
    required this.startedAt,
    this.completedAt,
    this.error,
    this.stepResults = const {},
    this.recoveredFailureSteps = const [],
    this.debugState,
    this.autoResumeAttemptCount,
    this.executingOnNode,
    this.lastHeartbeatAt,
    this.ownerId,
    this.externalMessages,
  });

  String executionId;

  ExecutionStatusEnum status;

  String workflowId;

  String? currentStep;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? completedSteps;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalSteps;

  /// Fraction complete, 0.0–1.0.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  double? progress;

  int startedAt;

  int? completedAt;

  String? error;

  /// Per-step results keyed by step name.
  Map<String, StepResult> stepResults;

  List<String> recoveredFailureSteps;

  /// An arbitrary JSON object.
  Map<String, Object>? debugState;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? autoResumeAttemptCount;

  String? executingOnNode;

  int? lastHeartbeatAt;

  String? ownerId;

  ExecutionExternalMessageSummaryDto? externalMessages;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ExecutionStatus &&
    other.executionId == executionId &&
    other.status == status &&
    other.workflowId == workflowId &&
    other.currentStep == currentStep &&
    other.completedSteps == completedSteps &&
    other.totalSteps == totalSteps &&
    other.progress == progress &&
    other.startedAt == startedAt &&
    other.completedAt == completedAt &&
    other.error == error &&
    _deepEquality.equals(other.stepResults, stepResults) &&
    _deepEquality.equals(other.recoveredFailureSteps, recoveredFailureSteps) &&
    _deepEquality.equals(other.debugState, debugState) &&
    other.autoResumeAttemptCount == autoResumeAttemptCount &&
    other.executingOnNode == executingOnNode &&
    other.lastHeartbeatAt == lastHeartbeatAt &&
    other.ownerId == ownerId &&
    other.externalMessages == externalMessages;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (executionId.hashCode) +
    (status.hashCode) +
    (workflowId.hashCode) +
    (currentStep == null ? 0 : currentStep!.hashCode) +
    (completedSteps == null ? 0 : completedSteps!.hashCode) +
    (totalSteps == null ? 0 : totalSteps!.hashCode) +
    (progress == null ? 0 : progress!.hashCode) +
    (startedAt.hashCode) +
    (completedAt == null ? 0 : completedAt!.hashCode) +
    (error == null ? 0 : error!.hashCode) +
    (stepResults.hashCode) +
    (recoveredFailureSteps.hashCode) +
    (debugState == null ? 0 : debugState!.hashCode) +
    (autoResumeAttemptCount == null ? 0 : autoResumeAttemptCount!.hashCode) +
    (executingOnNode == null ? 0 : executingOnNode!.hashCode) +
    (lastHeartbeatAt == null ? 0 : lastHeartbeatAt!.hashCode) +
    (ownerId == null ? 0 : ownerId!.hashCode) +
    (externalMessages == null ? 0 : externalMessages!.hashCode);

  @override
  String toString() => 'ExecutionStatus[executionId=$executionId, status=$status, workflowId=$workflowId, currentStep=$currentStep, completedSteps=$completedSteps, totalSteps=$totalSteps, progress=$progress, startedAt=$startedAt, completedAt=$completedAt, error=$error, stepResults=$stepResults, recoveredFailureSteps=$recoveredFailureSteps, debugState=$debugState, autoResumeAttemptCount=$autoResumeAttemptCount, executingOnNode=$executingOnNode, lastHeartbeatAt=$lastHeartbeatAt, ownerId=$ownerId, externalMessages=$externalMessages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'executionId'] = this.executionId;
      json[r'status'] = this.status;
      json[r'workflowId'] = this.workflowId;
    if (this.currentStep != null) {
      json[r'currentStep'] = this.currentStep;
    } else {
      json[r'currentStep'] = null;
    }
    if (this.completedSteps != null) {
      json[r'completedSteps'] = this.completedSteps;
    } else {
      json[r'completedSteps'] = null;
    }
    if (this.totalSteps != null) {
      json[r'totalSteps'] = this.totalSteps;
    } else {
      json[r'totalSteps'] = null;
    }
    if (this.progress != null) {
      json[r'progress'] = this.progress;
    } else {
      json[r'progress'] = null;
    }
      json[r'startedAt'] = this.startedAt;
    if (this.completedAt != null) {
      json[r'completedAt'] = this.completedAt;
    } else {
      json[r'completedAt'] = null;
    }
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
      json[r'stepResults'] = this.stepResults;
      json[r'recoveredFailureSteps'] = this.recoveredFailureSteps;
    if (this.debugState != null) {
      json[r'debugState'] = this.debugState;
    } else {
      json[r'debugState'] = null;
    }
    if (this.autoResumeAttemptCount != null) {
      json[r'autoResumeAttemptCount'] = this.autoResumeAttemptCount;
    } else {
      json[r'autoResumeAttemptCount'] = null;
    }
    if (this.executingOnNode != null) {
      json[r'executingOnNode'] = this.executingOnNode;
    } else {
      json[r'executingOnNode'] = null;
    }
    if (this.lastHeartbeatAt != null) {
      json[r'lastHeartbeatAt'] = this.lastHeartbeatAt;
    } else {
      json[r'lastHeartbeatAt'] = null;
    }
    if (this.ownerId != null) {
      json[r'ownerId'] = this.ownerId;
    } else {
      json[r'ownerId'] = null;
    }
    if (this.externalMessages != null) {
      json[r'externalMessages'] = this.externalMessages;
    } else {
      json[r'externalMessages'] = null;
    }
    return json;
  }

  /// Returns a new [ExecutionStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExecutionStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'executionId'), 'Required key "ExecutionStatus[executionId]" is missing from JSON.');
        assert(json[r'executionId'] != null, 'Required key "ExecutionStatus[executionId]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "ExecutionStatus[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "ExecutionStatus[status]" has a null value in JSON.');
        assert(json.containsKey(r'workflowId'), 'Required key "ExecutionStatus[workflowId]" is missing from JSON.');
        assert(json[r'workflowId'] != null, 'Required key "ExecutionStatus[workflowId]" has a null value in JSON.');
        assert(json.containsKey(r'startedAt'), 'Required key "ExecutionStatus[startedAt]" is missing from JSON.');
        assert(json[r'startedAt'] != null, 'Required key "ExecutionStatus[startedAt]" has a null value in JSON.');
        return true;
      }());

      return ExecutionStatus(
        executionId: mapValueOfType<String>(json, r'executionId')!,
        status: ExecutionStatusEnum.fromJson(json[r'status'])!,
        workflowId: mapValueOfType<String>(json, r'workflowId')!,
        currentStep: mapValueOfType<String>(json, r'currentStep'),
        completedSteps: mapValueOfType<int>(json, r'completedSteps'),
        totalSteps: mapValueOfType<int>(json, r'totalSteps'),
        progress: mapValueOfType<double>(json, r'progress'),
        startedAt: mapValueOfType<int>(json, r'startedAt')!,
        completedAt: mapValueOfType<int>(json, r'completedAt'),
        error: mapValueOfType<String>(json, r'error'),
        stepResults: StepResult.mapFromJson(json[r'stepResults']),
        recoveredFailureSteps: json[r'recoveredFailureSteps'] is Iterable
            ? (json[r'recoveredFailureSteps'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        debugState: mapCastOfType<String, Object>(json, r'debugState'),
        autoResumeAttemptCount: mapValueOfType<int>(json, r'autoResumeAttemptCount'),
        executingOnNode: mapValueOfType<String>(json, r'executingOnNode'),
        lastHeartbeatAt: mapValueOfType<int>(json, r'lastHeartbeatAt'),
        ownerId: mapValueOfType<String>(json, r'ownerId'),
        externalMessages: ExecutionExternalMessageSummaryDto.fromJson(json[r'externalMessages']),
      );
    }
    return null;
  }

  static List<ExecutionStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ExecutionStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExecutionStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExecutionStatus> mapFromJson(dynamic json) {
    final map = <String, ExecutionStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExecutionStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExecutionStatus-objects as value to a dart map
  static Map<String, List<ExecutionStatus>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ExecutionStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExecutionStatus.listFromJson(entry.value, growable: growable,);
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

