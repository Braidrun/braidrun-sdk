//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ModuleOutputSpecDto {
  /// Returns a new [ModuleOutputSpecDto] instance.
  ModuleOutputSpecDto({
    required this.name,
    this.type = 'string',
    this.description,
    required this.source_,
  });

  String name;

  String type;

  String? description;

  String source_;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ModuleOutputSpecDto &&
    other.name == name &&
    other.type == type &&
    other.description == description &&
    other.source_ == source_;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (type.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (source_.hashCode);

  @override
  String toString() => 'ModuleOutputSpecDto[name=$name, type=$type, description=$description, source_=$source_]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
      json[r'type'] = this.type;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'source'] = this.source_;
    return json;
  }

  /// Returns a new [ModuleOutputSpecDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ModuleOutputSpecDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "ModuleOutputSpecDto[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ModuleOutputSpecDto[name]" has a null value in JSON.');
        assert(json.containsKey(r'source'), 'Required key "ModuleOutputSpecDto[source]" is missing from JSON.');
        assert(json[r'source'] != null, 'Required key "ModuleOutputSpecDto[source]" has a null value in JSON.');
        return true;
      }());

      return ModuleOutputSpecDto(
        name: mapValueOfType<String>(json, r'name')!,
        type: mapValueOfType<String>(json, r'type') ?? 'string',
        description: mapValueOfType<String>(json, r'description'),
        source_: mapValueOfType<String>(json, r'source')!,
      );
    }
    return null;
  }

  static List<ModuleOutputSpecDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ModuleOutputSpecDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ModuleOutputSpecDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ModuleOutputSpecDto> mapFromJson(dynamic json) {
    final map = <String, ModuleOutputSpecDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ModuleOutputSpecDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ModuleOutputSpecDto-objects as value to a dart map
  static Map<String, List<ModuleOutputSpecDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ModuleOutputSpecDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ModuleOutputSpecDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'source',
  };
}

