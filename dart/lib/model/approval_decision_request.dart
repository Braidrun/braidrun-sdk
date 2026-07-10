//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApprovalDecisionRequest {
  /// Returns a new [ApprovalDecisionRequest] instance.
  ApprovalDecisionRequest({
    this.comment,
    this.editedItems = const {},
  });

  String? comment;

  /// Approved item subset keyed by group name. When omitted the engine uses the original items unchanged. 
  Map<String, List<Object>>? editedItems;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApprovalDecisionRequest &&
    other.comment == comment &&
    _deepEquality.equals(other.editedItems, editedItems);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (comment == null ? 0 : comment!.hashCode) +
    (editedItems == null ? 0 : editedItems!.hashCode);

  @override
  String toString() => 'ApprovalDecisionRequest[comment=$comment, editedItems=$editedItems]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.comment != null) {
      json[r'comment'] = this.comment;
    } else {
      json[r'comment'] = null;
    }
    if (this.editedItems != null) {
      json[r'editedItems'] = this.editedItems;
    } else {
      json[r'editedItems'] = null;
    }
    return json;
  }

  /// Returns a new [ApprovalDecisionRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApprovalDecisionRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return ApprovalDecisionRequest(
        comment: mapValueOfType<String>(json, r'comment'),
        editedItems: json[r'editedItems'] == null
          ? const {}
            : (json[r'editedItems'] as Map<String, dynamic>).map((k, v) => MapEntry(k, v == null ? const <Object?>[] : (v as List).map((value) => value as Object?).toList(growable: false))),
      );
    }
    return null;
  }

  static List<ApprovalDecisionRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalDecisionRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalDecisionRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApprovalDecisionRequest> mapFromJson(dynamic json) {
    final map = <String, ApprovalDecisionRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApprovalDecisionRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApprovalDecisionRequest-objects as value to a dart map
  static Map<String, List<ApprovalDecisionRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApprovalDecisionRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApprovalDecisionRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

