//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WorkflowListEnvelope {
  /// Returns a new [WorkflowListEnvelope] instance.
  WorkflowListEnvelope({
    this.workflows = const [],
    required this.total,
  });

  List<WorkflowDto> workflows;

  int total;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WorkflowListEnvelope &&
    _deepEquality.equals(other.workflows, workflows) &&
    other.total == total;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workflows.hashCode) +
    (total.hashCode);

  @override
  String toString() => 'WorkflowListEnvelope[workflows=$workflows, total=$total]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'workflows'] = this.workflows;
      json[r'total'] = this.total;
    return json;
  }

  /// Returns a new [WorkflowListEnvelope] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowListEnvelope? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'workflows'), 'Required key "WorkflowListEnvelope[workflows]" is missing from JSON.');
        assert(json[r'workflows'] != null, 'Required key "WorkflowListEnvelope[workflows]" has a null value in JSON.');
        assert(json.containsKey(r'total'), 'Required key "WorkflowListEnvelope[total]" is missing from JSON.');
        assert(json[r'total'] != null, 'Required key "WorkflowListEnvelope[total]" has a null value in JSON.');
        return true;
      }());

      return WorkflowListEnvelope(
        workflows: WorkflowDto.listFromJson(json[r'workflows']),
        total: mapValueOfType<int>(json, r'total')!,
      );
    }
    return null;
  }

  static List<WorkflowListEnvelope> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WorkflowListEnvelope>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowListEnvelope.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowListEnvelope> mapFromJson(dynamic json) {
    final map = <String, WorkflowListEnvelope>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowListEnvelope.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowListEnvelope-objects as value to a dart map
  static Map<String, List<WorkflowListEnvelope>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WorkflowListEnvelope>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowListEnvelope.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'workflows',
    'total',
  };
}

