//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WorkflowPermissionsDto {
  /// Returns a new [WorkflowPermissionsDto] instance.
  WorkflowPermissionsDto({
    this.canView,
    this.canExecute,
    this.canEdit,
    this.canShare,
    this.canDelete,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? canView;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? canExecute;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? canEdit;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? canShare;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? canDelete;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WorkflowPermissionsDto &&
    other.canView == canView &&
    other.canExecute == canExecute &&
    other.canEdit == canEdit &&
    other.canShare == canShare &&
    other.canDelete == canDelete;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (canView == null ? 0 : canView!.hashCode) +
    (canExecute == null ? 0 : canExecute!.hashCode) +
    (canEdit == null ? 0 : canEdit!.hashCode) +
    (canShare == null ? 0 : canShare!.hashCode) +
    (canDelete == null ? 0 : canDelete!.hashCode);

  @override
  String toString() => 'WorkflowPermissionsDto[canView=$canView, canExecute=$canExecute, canEdit=$canEdit, canShare=$canShare, canDelete=$canDelete]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.canView != null) {
      json[r'canView'] = this.canView;
    } else {
      json[r'canView'] = null;
    }
    if (this.canExecute != null) {
      json[r'canExecute'] = this.canExecute;
    } else {
      json[r'canExecute'] = null;
    }
    if (this.canEdit != null) {
      json[r'canEdit'] = this.canEdit;
    } else {
      json[r'canEdit'] = null;
    }
    if (this.canShare != null) {
      json[r'canShare'] = this.canShare;
    } else {
      json[r'canShare'] = null;
    }
    if (this.canDelete != null) {
      json[r'canDelete'] = this.canDelete;
    } else {
      json[r'canDelete'] = null;
    }
    return json;
  }

  /// Returns a new [WorkflowPermissionsDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowPermissionsDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return WorkflowPermissionsDto(
        canView: mapValueOfType<bool>(json, r'canView'),
        canExecute: mapValueOfType<bool>(json, r'canExecute'),
        canEdit: mapValueOfType<bool>(json, r'canEdit'),
        canShare: mapValueOfType<bool>(json, r'canShare'),
        canDelete: mapValueOfType<bool>(json, r'canDelete'),
      );
    }
    return null;
  }

  static List<WorkflowPermissionsDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WorkflowPermissionsDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowPermissionsDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowPermissionsDto> mapFromJson(dynamic json) {
    final map = <String, WorkflowPermissionsDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowPermissionsDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowPermissionsDto-objects as value to a dart map
  static Map<String, List<WorkflowPermissionsDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WorkflowPermissionsDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowPermissionsDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

