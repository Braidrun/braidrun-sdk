//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApprovalReviewableGroup {
  /// Returns a new [ApprovalReviewableGroup] instance.
  ApprovalReviewableGroup({
    required this.name,
    required this.sourceVar,
    required this.outputVar,
    this.title,
    this.keyField,
    this.columns = const [],
    this.items,
    this.itemsCount,
    this.sourcePath,
  });

  String name;

  String sourceVar;

  String outputVar;

  String? title;

  String? keyField;

  List<ReviewableActionColumnDto> columns;

  /// Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items. 
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  List<Object>? items;

  /// Row count; preserved even when `items` is stripped.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? itemsCount;

  String? sourcePath;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApprovalReviewableGroup &&
    other.name == name &&
    other.sourceVar == sourceVar &&
    other.outputVar == outputVar &&
    other.title == title &&
    other.keyField == keyField &&
    _deepEquality.equals(other.columns, columns) &&
    _deepEquality.equals(other.items, items) &&
    other.itemsCount == itemsCount &&
    other.sourcePath == sourcePath;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (sourceVar.hashCode) +
    (outputVar.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (keyField == null ? 0 : keyField!.hashCode) +
    (columns.hashCode) +
    (items == null ? 0 : items!.hashCode) +
    (itemsCount == null ? 0 : itemsCount!.hashCode) +
    (sourcePath == null ? 0 : sourcePath!.hashCode);

  @override
  String toString() => 'ApprovalReviewableGroup[name=$name, sourceVar=$sourceVar, outputVar=$outputVar, title=$title, keyField=$keyField, columns=$columns, items=$items, itemsCount=$itemsCount, sourcePath=$sourcePath]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
      json[r'sourceVar'] = this.sourceVar;
      json[r'outputVar'] = this.outputVar;
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    if (this.keyField != null) {
      json[r'keyField'] = this.keyField;
    } else {
      json[r'keyField'] = null;
    }
      json[r'columns'] = this.columns;
    if (this.items != null) {
      json[r'items'] = this.items;
    } else {
      json[r'items'] = null;
    }
    if (this.itemsCount != null) {
      json[r'itemsCount'] = this.itemsCount;
    } else {
      json[r'itemsCount'] = null;
    }
    if (this.sourcePath != null) {
      json[r'sourcePath'] = this.sourcePath;
    } else {
      json[r'sourcePath'] = null;
    }
    return json;
  }

  /// Returns a new [ApprovalReviewableGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApprovalReviewableGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "ApprovalReviewableGroup[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ApprovalReviewableGroup[name]" has a null value in JSON.');
        assert(json.containsKey(r'sourceVar'), 'Required key "ApprovalReviewableGroup[sourceVar]" is missing from JSON.');
        assert(json[r'sourceVar'] != null, 'Required key "ApprovalReviewableGroup[sourceVar]" has a null value in JSON.');
        assert(json.containsKey(r'outputVar'), 'Required key "ApprovalReviewableGroup[outputVar]" is missing from JSON.');
        assert(json[r'outputVar'] != null, 'Required key "ApprovalReviewableGroup[outputVar]" has a null value in JSON.');
        return true;
      }());

      return ApprovalReviewableGroup(
        name: mapValueOfType<String>(json, r'name')!,
        sourceVar: mapValueOfType<String>(json, r'sourceVar')!,
        outputVar: mapValueOfType<String>(json, r'outputVar')!,
        title: mapValueOfType<String>(json, r'title'),
        keyField: mapValueOfType<String>(json, r'keyField'),
        columns: ReviewableActionColumnDto.listFromJson(json[r'columns']),
        items: json[r'items'] is Iterable
            ? (json[r'items'] as Iterable).cast<Object>().toList(growable: false)
            : null,
        itemsCount: mapValueOfType<int>(json, r'itemsCount'),
        sourcePath: mapValueOfType<String>(json, r'sourcePath'),
      );
    }
    return null;
  }

  static List<ApprovalReviewableGroup> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalReviewableGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalReviewableGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApprovalReviewableGroup> mapFromJson(dynamic json) {
    final map = <String, ApprovalReviewableGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApprovalReviewableGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApprovalReviewableGroup-objects as value to a dart map
  static Map<String, List<ApprovalReviewableGroup>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApprovalReviewableGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApprovalReviewableGroup.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'sourceVar',
    'outputVar',
  };
}

