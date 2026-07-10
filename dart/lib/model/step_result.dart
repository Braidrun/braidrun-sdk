//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class StepResult {
  /// Returns a new [StepResult] instance.
  StepResult({
    required this.stepName,
    required this.status,
    this.output,
    this.error,
    required this.startedAt,
    this.completedAt,
    this.duration,
    this.agentName,
    this.retries,
    this.events = const [],
    this.stepType = 'normal',
    this.artifacts = const [],
    this.groupChatMessages = const [],
    this.iterationInfo,
    this.delegationRecords = const [],
    this.parentStepName,
    this.subWorkflowName,
    this.producedVariables = const {},
  });

  String stepName;

  String status;

  String? output;

  String? error;

  int startedAt;

  int? completedAt;

  int? duration;

  String? agentName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? retries;

  List<AgentEventDto> events;

  String stepType;

  List<ArtifactDto> artifacts;

  /// Group-chat messages emitted by the step (opaque structure).
  List<Map<String, Object>>? groupChatMessages;

  /// repeat_until iteration info (opaque structure).
  Map<String, Object>? iterationInfo;

  /// agent_based delegation records (opaque structure).
  List<Map<String, Object>>? delegationRecords;

  String? parentStepName;

  String? subWorkflowName;

  /// A map of string keys to string values.
  Map<String, String> producedVariables;

  @override
  bool operator ==(Object other) => identical(this, other) || other is StepResult &&
    other.stepName == stepName &&
    other.status == status &&
    other.output == output &&
    other.error == error &&
    other.startedAt == startedAt &&
    other.completedAt == completedAt &&
    other.duration == duration &&
    other.agentName == agentName &&
    other.retries == retries &&
    _deepEquality.equals(other.events, events) &&
    other.stepType == stepType &&
    _deepEquality.equals(other.artifacts, artifacts) &&
    _deepEquality.equals(other.groupChatMessages, groupChatMessages) &&
    _deepEquality.equals(other.iterationInfo, iterationInfo) &&
    _deepEquality.equals(other.delegationRecords, delegationRecords) &&
    other.parentStepName == parentStepName &&
    other.subWorkflowName == subWorkflowName &&
    _deepEquality.equals(other.producedVariables, producedVariables);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (stepName.hashCode) +
    (status.hashCode) +
    (output == null ? 0 : output!.hashCode) +
    (error == null ? 0 : error!.hashCode) +
    (startedAt.hashCode) +
    (completedAt == null ? 0 : completedAt!.hashCode) +
    (duration == null ? 0 : duration!.hashCode) +
    (agentName == null ? 0 : agentName!.hashCode) +
    (retries == null ? 0 : retries!.hashCode) +
    (events.hashCode) +
    (stepType.hashCode) +
    (artifacts.hashCode) +
    (groupChatMessages == null ? 0 : groupChatMessages!.hashCode) +
    (iterationInfo == null ? 0 : iterationInfo!.hashCode) +
    (delegationRecords == null ? 0 : delegationRecords!.hashCode) +
    (parentStepName == null ? 0 : parentStepName!.hashCode) +
    (subWorkflowName == null ? 0 : subWorkflowName!.hashCode) +
    (producedVariables.hashCode);

  @override
  String toString() => 'StepResult[stepName=$stepName, status=$status, output=$output, error=$error, startedAt=$startedAt, completedAt=$completedAt, duration=$duration, agentName=$agentName, retries=$retries, events=$events, stepType=$stepType, artifacts=$artifacts, groupChatMessages=$groupChatMessages, iterationInfo=$iterationInfo, delegationRecords=$delegationRecords, parentStepName=$parentStepName, subWorkflowName=$subWorkflowName, producedVariables=$producedVariables]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'stepName'] = this.stepName;
      json[r'status'] = this.status;
    if (this.output != null) {
      json[r'output'] = this.output;
    } else {
      json[r'output'] = null;
    }
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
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
    if (this.agentName != null) {
      json[r'agentName'] = this.agentName;
    } else {
      json[r'agentName'] = null;
    }
    if (this.retries != null) {
      json[r'retries'] = this.retries;
    } else {
      json[r'retries'] = null;
    }
      json[r'events'] = this.events;
      json[r'stepType'] = this.stepType;
      json[r'artifacts'] = this.artifacts;
    if (this.groupChatMessages != null) {
      json[r'groupChatMessages'] = this.groupChatMessages;
    } else {
      json[r'groupChatMessages'] = null;
    }
    if (this.iterationInfo != null) {
      json[r'iterationInfo'] = this.iterationInfo;
    } else {
      json[r'iterationInfo'] = null;
    }
    if (this.delegationRecords != null) {
      json[r'delegationRecords'] = this.delegationRecords;
    } else {
      json[r'delegationRecords'] = null;
    }
    if (this.parentStepName != null) {
      json[r'parentStepName'] = this.parentStepName;
    } else {
      json[r'parentStepName'] = null;
    }
    if (this.subWorkflowName != null) {
      json[r'subWorkflowName'] = this.subWorkflowName;
    } else {
      json[r'subWorkflowName'] = null;
    }
      json[r'producedVariables'] = this.producedVariables;
    return json;
  }

  /// Returns a new [StepResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static StepResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'stepName'), 'Required key "StepResult[stepName]" is missing from JSON.');
        assert(json[r'stepName'] != null, 'Required key "StepResult[stepName]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "StepResult[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "StepResult[status]" has a null value in JSON.');
        assert(json.containsKey(r'startedAt'), 'Required key "StepResult[startedAt]" is missing from JSON.');
        assert(json[r'startedAt'] != null, 'Required key "StepResult[startedAt]" has a null value in JSON.');
        return true;
      }());

      return StepResult(
        stepName: mapValueOfType<String>(json, r'stepName')!,
        status: mapValueOfType<String>(json, r'status')!,
        output: mapValueOfType<String>(json, r'output'),
        error: mapValueOfType<String>(json, r'error'),
        startedAt: mapValueOfType<int>(json, r'startedAt')!,
        completedAt: mapValueOfType<int>(json, r'completedAt'),
        duration: mapValueOfType<int>(json, r'duration'),
        agentName: mapValueOfType<String>(json, r'agentName'),
        retries: mapValueOfType<int>(json, r'retries'),
        events: AgentEventDto.listFromJson(json[r'events']),
        stepType: mapValueOfType<String>(json, r'stepType') ?? 'normal',
        artifacts: ArtifactDto.listFromJson(json[r'artifacts']),
        groupChatMessages: Map.listFromJson(json[r'groupChatMessages']),
        iterationInfo: mapCastOfType<String, Object>(json, r'iterationInfo'),
        delegationRecords: Map.listFromJson(json[r'delegationRecords']),
        parentStepName: mapValueOfType<String>(json, r'parentStepName'),
        subWorkflowName: mapValueOfType<String>(json, r'subWorkflowName'),
        producedVariables: mapCastOfType<String, String>(json, r'producedVariables') ?? const {},
      );
    }
    return null;
  }

  static List<StepResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <StepResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = StepResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, StepResult> mapFromJson(dynamic json) {
    final map = <String, StepResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = StepResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of StepResult-objects as value to a dart map
  static Map<String, List<StepResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<StepResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = StepResult.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'stepName',
    'status',
    'startedAt',
  };
}

