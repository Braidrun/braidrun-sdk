//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ModuleUsageExampleDto {
  /// Returns a new [ModuleUsageExampleDto] instance.
  ModuleUsageExampleDto({
    required this.title,
    this.inputs = const {},
    this.description,
  });

  String title;

  /// A map of string keys to string values.
  Map<String, String> inputs;

  String? description;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ModuleUsageExampleDto &&
    other.title == title &&
    _deepEquality.equals(other.inputs, inputs) &&
    other.description == description;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (title.hashCode) +
    (inputs.hashCode) +
    (description == null ? 0 : description!.hashCode);

  @override
  String toString() => 'ModuleUsageExampleDto[title=$title, inputs=$inputs, description=$description]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'title'] = this.title;
      json[r'inputs'] = this.inputs;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    return json;
  }

  /// Returns a new [ModuleUsageExampleDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ModuleUsageExampleDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'title'), 'Required key "ModuleUsageExampleDto[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "ModuleUsageExampleDto[title]" has a null value in JSON.');
        return true;
      }());

      return ModuleUsageExampleDto(
        title: mapValueOfType<String>(json, r'title')!,
        inputs: mapCastOfType<String, String>(json, r'inputs') ?? const {},
        description: mapValueOfType<String>(json, r'description'),
      );
    }
    return null;
  }

  static List<ModuleUsageExampleDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ModuleUsageExampleDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ModuleUsageExampleDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ModuleUsageExampleDto> mapFromJson(dynamic json) {
    final map = <String, ModuleUsageExampleDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ModuleUsageExampleDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ModuleUsageExampleDto-objects as value to a dart map
  static Map<String, List<ModuleUsageExampleDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ModuleUsageExampleDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ModuleUsageExampleDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'title',
  };
}

