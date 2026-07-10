//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WorkflowModuleContractDto {
  /// Returns a new [WorkflowModuleContractDto] instance.
  WorkflowModuleContractDto({
    this.enabled,
    this.displayName,
    this.description,
    this.category,
    this.icon,
    this.tags = const [],
    this.inputs = const [],
    this.outputs = const [],
    this.contractVersion,
    this.deprecated,
    this.deprecationNote,
    this.examples = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  String? displayName;

  String? description;

  String? category;

  String? icon;

  List<String> tags;

  List<ModuleInputSpecDto> inputs;

  List<ModuleOutputSpecDto> outputs;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? contractVersion;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? deprecated;

  String? deprecationNote;

  List<ModuleUsageExampleDto> examples;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WorkflowModuleContractDto &&
    other.enabled == enabled &&
    other.displayName == displayName &&
    other.description == description &&
    other.category == category &&
    other.icon == icon &&
    _deepEquality.equals(other.tags, tags) &&
    _deepEquality.equals(other.inputs, inputs) &&
    _deepEquality.equals(other.outputs, outputs) &&
    other.contractVersion == contractVersion &&
    other.deprecated == deprecated &&
    other.deprecationNote == deprecationNote &&
    _deepEquality.equals(other.examples, examples);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (enabled == null ? 0 : enabled!.hashCode) +
    (displayName == null ? 0 : displayName!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (icon == null ? 0 : icon!.hashCode) +
    (tags.hashCode) +
    (inputs.hashCode) +
    (outputs.hashCode) +
    (contractVersion == null ? 0 : contractVersion!.hashCode) +
    (deprecated == null ? 0 : deprecated!.hashCode) +
    (deprecationNote == null ? 0 : deprecationNote!.hashCode) +
    (examples.hashCode);

  @override
  String toString() => 'WorkflowModuleContractDto[enabled=$enabled, displayName=$displayName, description=$description, category=$category, icon=$icon, tags=$tags, inputs=$inputs, outputs=$outputs, contractVersion=$contractVersion, deprecated=$deprecated, deprecationNote=$deprecationNote, examples=$examples]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.displayName != null) {
      json[r'displayName'] = this.displayName;
    } else {
      json[r'displayName'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    if (this.icon != null) {
      json[r'icon'] = this.icon;
    } else {
      json[r'icon'] = null;
    }
      json[r'tags'] = this.tags;
      json[r'inputs'] = this.inputs;
      json[r'outputs'] = this.outputs;
    if (this.contractVersion != null) {
      json[r'contractVersion'] = this.contractVersion;
    } else {
      json[r'contractVersion'] = null;
    }
    if (this.deprecated != null) {
      json[r'deprecated'] = this.deprecated;
    } else {
      json[r'deprecated'] = null;
    }
    if (this.deprecationNote != null) {
      json[r'deprecationNote'] = this.deprecationNote;
    } else {
      json[r'deprecationNote'] = null;
    }
      json[r'examples'] = this.examples;
    return json;
  }

  /// Returns a new [WorkflowModuleContractDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowModuleContractDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return WorkflowModuleContractDto(
        enabled: mapValueOfType<bool>(json, r'enabled'),
        displayName: mapValueOfType<String>(json, r'displayName'),
        description: mapValueOfType<String>(json, r'description'),
        category: mapValueOfType<String>(json, r'category'),
        icon: mapValueOfType<String>(json, r'icon'),
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        inputs: ModuleInputSpecDto.listFromJson(json[r'inputs']),
        outputs: ModuleOutputSpecDto.listFromJson(json[r'outputs']),
        contractVersion: mapValueOfType<String>(json, r'contractVersion'),
        deprecated: mapValueOfType<bool>(json, r'deprecated'),
        deprecationNote: mapValueOfType<String>(json, r'deprecationNote'),
        examples: ModuleUsageExampleDto.listFromJson(json[r'examples']),
      );
    }
    return null;
  }

  static List<WorkflowModuleContractDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WorkflowModuleContractDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowModuleContractDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowModuleContractDto> mapFromJson(dynamic json) {
    final map = <String, WorkflowModuleContractDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowModuleContractDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowModuleContractDto-objects as value to a dart map
  static Map<String, List<WorkflowModuleContractDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WorkflowModuleContractDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowModuleContractDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

