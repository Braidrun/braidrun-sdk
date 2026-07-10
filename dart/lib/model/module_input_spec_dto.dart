//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ModuleInputSpecDto {
  /// Returns a new [ModuleInputSpecDto] instance.
  ModuleInputSpecDto({
    required this.name,
    this.type = 'string',
    this.required_,
    this.default_,
    this.description,
    this.example,
    this.mapsToVariable,
    this.allowedValues = const [],
    this.min,
    this.max,
  });

  String name;

  String type;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? required_;

  String? default_;

  String? description;

  String? example;

  String? mapsToVariable;

  List<String>? allowedValues;

  double? min;

  double? max;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ModuleInputSpecDto &&
    other.name == name &&
    other.type == type &&
    other.required_ == required_ &&
    other.default_ == default_ &&
    other.description == description &&
    other.example == example &&
    other.mapsToVariable == mapsToVariable &&
    _deepEquality.equals(other.allowedValues, allowedValues) &&
    other.min == min &&
    other.max == max;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (type.hashCode) +
    (required_ == null ? 0 : required_!.hashCode) +
    (default_ == null ? 0 : default_!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (example == null ? 0 : example!.hashCode) +
    (mapsToVariable == null ? 0 : mapsToVariable!.hashCode) +
    (allowedValues == null ? 0 : allowedValues!.hashCode) +
    (min == null ? 0 : min!.hashCode) +
    (max == null ? 0 : max!.hashCode);

  @override
  String toString() => 'ModuleInputSpecDto[name=$name, type=$type, required_=$required_, default_=$default_, description=$description, example=$example, mapsToVariable=$mapsToVariable, allowedValues=$allowedValues, min=$min, max=$max]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
      json[r'type'] = this.type;
    if (this.required_ != null) {
      json[r'required'] = this.required_;
    } else {
      json[r'required'] = null;
    }
    if (this.default_ != null) {
      json[r'default'] = this.default_;
    } else {
      json[r'default'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.example != null) {
      json[r'example'] = this.example;
    } else {
      json[r'example'] = null;
    }
    if (this.mapsToVariable != null) {
      json[r'mapsToVariable'] = this.mapsToVariable;
    } else {
      json[r'mapsToVariable'] = null;
    }
    if (this.allowedValues != null) {
      json[r'allowedValues'] = this.allowedValues;
    } else {
      json[r'allowedValues'] = null;
    }
    if (this.min != null) {
      json[r'min'] = this.min;
    } else {
      json[r'min'] = null;
    }
    if (this.max != null) {
      json[r'max'] = this.max;
    } else {
      json[r'max'] = null;
    }
    return json;
  }

  /// Returns a new [ModuleInputSpecDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ModuleInputSpecDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "ModuleInputSpecDto[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ModuleInputSpecDto[name]" has a null value in JSON.');
        return true;
      }());

      return ModuleInputSpecDto(
        name: mapValueOfType<String>(json, r'name')!,
        type: mapValueOfType<String>(json, r'type') ?? 'string',
        required_: mapValueOfType<bool>(json, r'required'),
        default_: mapValueOfType<String>(json, r'default'),
        description: mapValueOfType<String>(json, r'description'),
        example: mapValueOfType<String>(json, r'example'),
        mapsToVariable: mapValueOfType<String>(json, r'mapsToVariable'),
        allowedValues: json[r'allowedValues'] is Iterable
            ? (json[r'allowedValues'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        min: mapValueOfType<double>(json, r'min'),
        max: mapValueOfType<double>(json, r'max'),
      );
    }
    return null;
  }

  static List<ModuleInputSpecDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ModuleInputSpecDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ModuleInputSpecDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ModuleInputSpecDto> mapFromJson(dynamic json) {
    final map = <String, ModuleInputSpecDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ModuleInputSpecDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ModuleInputSpecDto-objects as value to a dart map
  static Map<String, List<ModuleInputSpecDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ModuleInputSpecDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ModuleInputSpecDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

