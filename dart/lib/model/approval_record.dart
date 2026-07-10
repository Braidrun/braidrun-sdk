//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApprovalRecord {
  /// Returns a new [ApprovalRecord] instance.
  ApprovalRecord({
    required this.id,
    required this.executionId,
    required this.workflowId,
    this.workflowName,
    required this.stepName,
    required this.ownerId,
    required this.status,
    this.approvers = const [],
    this.approvalMessage,
    this.timeout,
    this.decidedBy,
    this.decisionComment,
    this.createdAt,
    this.decidedAt,
    this.expiresAt,
    this.parentStepPath,
    this.reviewableGroups = const [],
    this.editedItems = const {},
  });

  String id;

  String executionId;

  String workflowId;

  String? workflowName;

  String stepName;

  String ownerId;

  ApprovalStatusEnum status;

  List<String> approvers;

  String? approvalMessage;

  /// Timeout in seconds.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? timeout;

  String? decidedBy;

  String? decisionComment;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? createdAt;

  int? decidedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? expiresAt;

  String? parentStepPath;

  List<ApprovalReviewableGroup> reviewableGroups;

  /// Approved item subset keyed by group name.
  Map<String, List<Object>>? editedItems;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApprovalRecord &&
    other.id == id &&
    other.executionId == executionId &&
    other.workflowId == workflowId &&
    other.workflowName == workflowName &&
    other.stepName == stepName &&
    other.ownerId == ownerId &&
    other.status == status &&
    _deepEquality.equals(other.approvers, approvers) &&
    other.approvalMessage == approvalMessage &&
    other.timeout == timeout &&
    other.decidedBy == decidedBy &&
    other.decisionComment == decisionComment &&
    other.createdAt == createdAt &&
    other.decidedAt == decidedAt &&
    other.expiresAt == expiresAt &&
    other.parentStepPath == parentStepPath &&
    _deepEquality.equals(other.reviewableGroups, reviewableGroups) &&
    _deepEquality.equals(other.editedItems, editedItems);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (executionId.hashCode) +
    (workflowId.hashCode) +
    (workflowName == null ? 0 : workflowName!.hashCode) +
    (stepName.hashCode) +
    (ownerId.hashCode) +
    (status.hashCode) +
    (approvers.hashCode) +
    (approvalMessage == null ? 0 : approvalMessage!.hashCode) +
    (timeout == null ? 0 : timeout!.hashCode) +
    (decidedBy == null ? 0 : decidedBy!.hashCode) +
    (decisionComment == null ? 0 : decisionComment!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (decidedAt == null ? 0 : decidedAt!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (parentStepPath == null ? 0 : parentStepPath!.hashCode) +
    (reviewableGroups.hashCode) +
    (editedItems == null ? 0 : editedItems!.hashCode);

  @override
  String toString() => 'ApprovalRecord[id=$id, executionId=$executionId, workflowId=$workflowId, workflowName=$workflowName, stepName=$stepName, ownerId=$ownerId, status=$status, approvers=$approvers, approvalMessage=$approvalMessage, timeout=$timeout, decidedBy=$decidedBy, decisionComment=$decisionComment, createdAt=$createdAt, decidedAt=$decidedAt, expiresAt=$expiresAt, parentStepPath=$parentStepPath, reviewableGroups=$reviewableGroups, editedItems=$editedItems]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'executionId'] = this.executionId;
      json[r'workflowId'] = this.workflowId;
    if (this.workflowName != null) {
      json[r'workflowName'] = this.workflowName;
    } else {
      json[r'workflowName'] = null;
    }
      json[r'stepName'] = this.stepName;
      json[r'ownerId'] = this.ownerId;
      json[r'status'] = this.status;
      json[r'approvers'] = this.approvers;
    if (this.approvalMessage != null) {
      json[r'approvalMessage'] = this.approvalMessage;
    } else {
      json[r'approvalMessage'] = null;
    }
    if (this.timeout != null) {
      json[r'timeout'] = this.timeout;
    } else {
      json[r'timeout'] = null;
    }
    if (this.decidedBy != null) {
      json[r'decidedBy'] = this.decidedBy;
    } else {
      json[r'decidedBy'] = null;
    }
    if (this.decisionComment != null) {
      json[r'decisionComment'] = this.decisionComment;
    } else {
      json[r'decisionComment'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.decidedAt != null) {
      json[r'decidedAt'] = this.decidedAt;
    } else {
      json[r'decidedAt'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expiresAt'] = this.expiresAt;
    } else {
      json[r'expiresAt'] = null;
    }
    if (this.parentStepPath != null) {
      json[r'parentStepPath'] = this.parentStepPath;
    } else {
      json[r'parentStepPath'] = null;
    }
      json[r'reviewableGroups'] = this.reviewableGroups;
    if (this.editedItems != null) {
      json[r'editedItems'] = this.editedItems;
    } else {
      json[r'editedItems'] = null;
    }
    return json;
  }

  /// Returns a new [ApprovalRecord] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApprovalRecord? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "ApprovalRecord[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ApprovalRecord[id]" has a null value in JSON.');
        assert(json.containsKey(r'executionId'), 'Required key "ApprovalRecord[executionId]" is missing from JSON.');
        assert(json[r'executionId'] != null, 'Required key "ApprovalRecord[executionId]" has a null value in JSON.');
        assert(json.containsKey(r'workflowId'), 'Required key "ApprovalRecord[workflowId]" is missing from JSON.');
        assert(json[r'workflowId'] != null, 'Required key "ApprovalRecord[workflowId]" has a null value in JSON.');
        assert(json.containsKey(r'stepName'), 'Required key "ApprovalRecord[stepName]" is missing from JSON.');
        assert(json[r'stepName'] != null, 'Required key "ApprovalRecord[stepName]" has a null value in JSON.');
        assert(json.containsKey(r'ownerId'), 'Required key "ApprovalRecord[ownerId]" is missing from JSON.');
        assert(json[r'ownerId'] != null, 'Required key "ApprovalRecord[ownerId]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "ApprovalRecord[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "ApprovalRecord[status]" has a null value in JSON.');
        return true;
      }());

      return ApprovalRecord(
        id: mapValueOfType<String>(json, r'id')!,
        executionId: mapValueOfType<String>(json, r'executionId')!,
        workflowId: mapValueOfType<String>(json, r'workflowId')!,
        workflowName: mapValueOfType<String>(json, r'workflowName'),
        stepName: mapValueOfType<String>(json, r'stepName')!,
        ownerId: mapValueOfType<String>(json, r'ownerId')!,
        status: ApprovalStatusEnum.fromJson(json[r'status'])!,
        approvers: json[r'approvers'] is Iterable
            ? (json[r'approvers'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        approvalMessage: mapValueOfType<String>(json, r'approvalMessage'),
        timeout: mapValueOfType<int>(json, r'timeout'),
        decidedBy: mapValueOfType<String>(json, r'decidedBy'),
        decisionComment: mapValueOfType<String>(json, r'decisionComment'),
        createdAt: mapValueOfType<int>(json, r'createdAt'),
        decidedAt: mapValueOfType<int>(json, r'decidedAt'),
        expiresAt: mapValueOfType<int>(json, r'expiresAt'),
        parentStepPath: mapValueOfType<String>(json, r'parentStepPath'),
        reviewableGroups: ApprovalReviewableGroup.listFromJson(json[r'reviewableGroups']),
        editedItems: json[r'editedItems'] == null
          ? const {}
            : (json[r'editedItems'] as Map<String, dynamic>).map((k, v) => MapEntry(k, v == null ? const <Object?>[] : (v as List).map((value) => value as Object?).toList(growable: false))),
      );
    }
    return null;
  }

  static List<ApprovalRecord> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalRecord>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalRecord.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApprovalRecord> mapFromJson(dynamic json) {
    final map = <String, ApprovalRecord>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApprovalRecord.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApprovalRecord-objects as value to a dart map
  static Map<String, List<ApprovalRecord>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApprovalRecord>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApprovalRecord.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'executionId',
    'workflowId',
    'stepName',
    'ownerId',
    'status',
  };
}

