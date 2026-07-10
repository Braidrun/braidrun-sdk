//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ReviewableActionColumnDto {
  /// Returns a new [ReviewableActionColumnDto] instance.
  ReviewableActionColumnDto({
    required this.key,
    this.label,
    this.type = 'string',
    this.editable,
  });

  String key;

  String? label;

  String type;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? editable;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ReviewableActionColumnDto &&
    other.key == key &&
    other.label == label &&
    other.type == type &&
    other.editable == editable;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (key.hashCode) +
    (label == null ? 0 : label!.hashCode) +
    (type.hashCode) +
    (editable == null ? 0 : editable!.hashCode);

  @override
  String toString() => 'ReviewableActionColumnDto[key=$key, label=$label, type=$type, editable=$editable]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'key'] = this.key;
    if (this.label != null) {
      json[r'label'] = this.label;
    } else {
      json[r'label'] = null;
    }
      json[r'type'] = this.type;
    if (this.editable != null) {
      json[r'editable'] = this.editable;
    } else {
      json[r'editable'] = null;
    }
    return json;
  }

  /// Returns a new [ReviewableActionColumnDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ReviewableActionColumnDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'key'), 'Required key "ReviewableActionColumnDto[key]" is missing from JSON.');
        assert(json[r'key'] != null, 'Required key "ReviewableActionColumnDto[key]" has a null value in JSON.');
        return true;
      }());

      return ReviewableActionColumnDto(
        key: mapValueOfType<String>(json, r'key')!,
        label: mapValueOfType<String>(json, r'label'),
        type: mapValueOfType<String>(json, r'type') ?? 'string',
        editable: mapValueOfType<bool>(json, r'editable'),
      );
    }
    return null;
  }

  static List<ReviewableActionColumnDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ReviewableActionColumnDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ReviewableActionColumnDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ReviewableActionColumnDto> mapFromJson(dynamic json) {
    final map = <String, ReviewableActionColumnDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ReviewableActionColumnDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ReviewableActionColumnDto-objects as value to a dart map
  static Map<String, List<ReviewableActionColumnDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ReviewableActionColumnDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ReviewableActionColumnDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'key',
  };
}

