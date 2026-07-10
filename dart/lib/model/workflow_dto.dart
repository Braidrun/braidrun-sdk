//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WorkflowDto {
  /// Returns a new [WorkflowDto] instance.
  WorkflowDto({
    required this.id,
    required this.name,
    required this.version,
    required this.description,
    this.ownerId,
    this.variables = const {},
    this.variableTypes = const {},
    this.variableTags = const {},
    this.agents = const {},
    this.workflow = const [],
    this.errorHandling,
    this.timeout,
    this.directoryIsolation,
    this.concurrency,
    this.knowledgeBase,
    this.globalAgent,
    this.codePreamble = const {},
    this.createdAt,
    this.updatedAt,
    this.tags = const [],
    this.category,
    this.folderPath,
    this.module,
    this.permissions,
    this.recovery,
    this.proxy,
    this.marketplaceLink,
    this.sourceTemplateId,
    this.sourceTemplateVersion,
  });

  String id;

  String name;

  String version;

  String description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ownerId;

  /// A map of string keys to string values.
  Map<String, String> variables;

  /// A map of string keys to string values.
  Map<String, String> variableTypes;

  /// A map of string keys to string values.
  Map<String, String> variableTags;

  /// Agent definitions keyed by agent name (opaque authoring structure).
  Map<String, Object> agents;

  /// Ordered workflow steps (opaque authoring structure).
  List<Map<String, Object>> workflow;

  /// An arbitrary JSON object.
  Map<String, Object>? errorHandling;

  /// An arbitrary JSON object.
  Map<String, Object>? timeout;

  /// An arbitrary JSON object.
  Map<String, Object>? directoryIsolation;

  /// An arbitrary JSON object.
  Map<String, Object>? concurrency;

  /// An arbitrary JSON object.
  Map<String, Object>? knowledgeBase;

  /// An arbitrary JSON object.
  Map<String, Object>? globalAgent;

  /// Per-language code preamble config (opaque authoring structure).
  Map<String, Object>? codePreamble;

  /// Creation time (epoch ms).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? createdAt;

  /// Last update time (epoch ms).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? updatedAt;

  List<String> tags;

  String? category;

  /// UI folder path. Empty/null means root.
  String? folderPath;

  WorkflowModuleContractDto? module;

  WorkflowPermissionsDto? permissions;

  /// An arbitrary JSON object.
  Map<String, Object>? recovery;

  /// An arbitrary JSON object.
  Map<String, Object>? proxy;

  /// An arbitrary JSON object.
  Map<String, Object>? marketplaceLink;

  String? sourceTemplateId;

  String? sourceTemplateVersion;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WorkflowDto &&
    other.id == id &&
    other.name == name &&
    other.version == version &&
    other.description == description &&
    other.ownerId == ownerId &&
    _deepEquality.equals(other.variables, variables) &&
    _deepEquality.equals(other.variableTypes, variableTypes) &&
    _deepEquality.equals(other.variableTags, variableTags) &&
    _deepEquality.equals(other.agents, agents) &&
    _deepEquality.equals(other.workflow, workflow) &&
    _deepEquality.equals(other.errorHandling, errorHandling) &&
    _deepEquality.equals(other.timeout, timeout) &&
    _deepEquality.equals(other.directoryIsolation, directoryIsolation) &&
    _deepEquality.equals(other.concurrency, concurrency) &&
    _deepEquality.equals(other.knowledgeBase, knowledgeBase) &&
    _deepEquality.equals(other.globalAgent, globalAgent) &&
    _deepEquality.equals(other.codePreamble, codePreamble) &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    _deepEquality.equals(other.tags, tags) &&
    other.category == category &&
    other.folderPath == folderPath &&
    other.module == module &&
    other.permissions == permissions &&
    _deepEquality.equals(other.recovery, recovery) &&
    _deepEquality.equals(other.proxy, proxy) &&
    _deepEquality.equals(other.marketplaceLink, marketplaceLink) &&
    other.sourceTemplateId == sourceTemplateId &&
    other.sourceTemplateVersion == sourceTemplateVersion;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (name.hashCode) +
    (version.hashCode) +
    (description.hashCode) +
    (ownerId == null ? 0 : ownerId!.hashCode) +
    (variables.hashCode) +
    (variableTypes.hashCode) +
    (variableTags.hashCode) +
    (agents.hashCode) +
    (workflow.hashCode) +
    (errorHandling == null ? 0 : errorHandling!.hashCode) +
    (timeout == null ? 0 : timeout!.hashCode) +
    (directoryIsolation == null ? 0 : directoryIsolation!.hashCode) +
    (concurrency == null ? 0 : concurrency!.hashCode) +
    (knowledgeBase == null ? 0 : knowledgeBase!.hashCode) +
    (globalAgent == null ? 0 : globalAgent!.hashCode) +
    (codePreamble == null ? 0 : codePreamble!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (tags.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (folderPath == null ? 0 : folderPath!.hashCode) +
    (module == null ? 0 : module!.hashCode) +
    (permissions == null ? 0 : permissions!.hashCode) +
    (recovery == null ? 0 : recovery!.hashCode) +
    (proxy == null ? 0 : proxy!.hashCode) +
    (marketplaceLink == null ? 0 : marketplaceLink!.hashCode) +
    (sourceTemplateId == null ? 0 : sourceTemplateId!.hashCode) +
    (sourceTemplateVersion == null ? 0 : sourceTemplateVersion!.hashCode);

  @override
  String toString() => 'WorkflowDto[id=$id, name=$name, version=$version, description=$description, ownerId=$ownerId, variables=$variables, variableTypes=$variableTypes, variableTags=$variableTags, agents=$agents, workflow=$workflow, errorHandling=$errorHandling, timeout=$timeout, directoryIsolation=$directoryIsolation, concurrency=$concurrency, knowledgeBase=$knowledgeBase, globalAgent=$globalAgent, codePreamble=$codePreamble, createdAt=$createdAt, updatedAt=$updatedAt, tags=$tags, category=$category, folderPath=$folderPath, module=$module, permissions=$permissions, recovery=$recovery, proxy=$proxy, marketplaceLink=$marketplaceLink, sourceTemplateId=$sourceTemplateId, sourceTemplateVersion=$sourceTemplateVersion]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'version'] = this.version;
      json[r'description'] = this.description;
    if (this.ownerId != null) {
      json[r'ownerId'] = this.ownerId;
    } else {
      json[r'ownerId'] = null;
    }
      json[r'variables'] = this.variables;
      json[r'variable_types'] = this.variableTypes;
      json[r'variable_tags'] = this.variableTags;
      json[r'agents'] = this.agents;
      json[r'workflow'] = this.workflow;
    if (this.errorHandling != null) {
      json[r'errorHandling'] = this.errorHandling;
    } else {
      json[r'errorHandling'] = null;
    }
    if (this.timeout != null) {
      json[r'timeout'] = this.timeout;
    } else {
      json[r'timeout'] = null;
    }
    if (this.directoryIsolation != null) {
      json[r'directoryIsolation'] = this.directoryIsolation;
    } else {
      json[r'directoryIsolation'] = null;
    }
    if (this.concurrency != null) {
      json[r'concurrency'] = this.concurrency;
    } else {
      json[r'concurrency'] = null;
    }
    if (this.knowledgeBase != null) {
      json[r'knowledgeBase'] = this.knowledgeBase;
    } else {
      json[r'knowledgeBase'] = null;
    }
    if (this.globalAgent != null) {
      json[r'globalAgent'] = this.globalAgent;
    } else {
      json[r'globalAgent'] = null;
    }
    if (this.codePreamble != null) {
      json[r'codePreamble'] = this.codePreamble;
    } else {
      json[r'codePreamble'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
      json[r'tags'] = this.tags;
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    if (this.folderPath != null) {
      json[r'folderPath'] = this.folderPath;
    } else {
      json[r'folderPath'] = null;
    }
    if (this.module != null) {
      json[r'module'] = this.module;
    } else {
      json[r'module'] = null;
    }
    if (this.permissions != null) {
      json[r'permissions'] = this.permissions;
    } else {
      json[r'permissions'] = null;
    }
    if (this.recovery != null) {
      json[r'recovery'] = this.recovery;
    } else {
      json[r'recovery'] = null;
    }
    if (this.proxy != null) {
      json[r'proxy'] = this.proxy;
    } else {
      json[r'proxy'] = null;
    }
    if (this.marketplaceLink != null) {
      json[r'marketplaceLink'] = this.marketplaceLink;
    } else {
      json[r'marketplaceLink'] = null;
    }
    if (this.sourceTemplateId != null) {
      json[r'sourceTemplateId'] = this.sourceTemplateId;
    } else {
      json[r'sourceTemplateId'] = null;
    }
    if (this.sourceTemplateVersion != null) {
      json[r'sourceTemplateVersion'] = this.sourceTemplateVersion;
    } else {
      json[r'sourceTemplateVersion'] = null;
    }
    return json;
  }

  /// Returns a new [WorkflowDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "WorkflowDto[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WorkflowDto[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "WorkflowDto[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "WorkflowDto[name]" has a null value in JSON.');
        assert(json.containsKey(r'version'), 'Required key "WorkflowDto[version]" is missing from JSON.');
        assert(json[r'version'] != null, 'Required key "WorkflowDto[version]" has a null value in JSON.');
        assert(json.containsKey(r'description'), 'Required key "WorkflowDto[description]" is missing from JSON.');
        assert(json[r'description'] != null, 'Required key "WorkflowDto[description]" has a null value in JSON.');
        return true;
      }());

      return WorkflowDto(
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        version: mapValueOfType<String>(json, r'version')!,
        description: mapValueOfType<String>(json, r'description')!,
        ownerId: mapValueOfType<String>(json, r'ownerId'),
        variables: mapCastOfType<String, String>(json, r'variables') ?? const {},
        variableTypes: mapCastOfType<String, String>(json, r'variable_types') ?? const {},
        variableTags: mapCastOfType<String, String>(json, r'variable_tags') ?? const {},
        agents: mapCastOfType<String, Object>(json, r'agents') ?? const {},
        workflow: Map.listFromJson(json[r'workflow']),
        errorHandling: mapCastOfType<String, Object>(json, r'errorHandling'),
        timeout: mapCastOfType<String, Object>(json, r'timeout'),
        directoryIsolation: mapCastOfType<String, Object>(json, r'directoryIsolation'),
        concurrency: mapCastOfType<String, Object>(json, r'concurrency'),
        knowledgeBase: mapCastOfType<String, Object>(json, r'knowledgeBase'),
        globalAgent: mapCastOfType<String, Object>(json, r'globalAgent'),
        codePreamble: mapCastOfType<String, Object>(json, r'codePreamble') ?? const {},
        createdAt: mapValueOfType<int>(json, r'createdAt'),
        updatedAt: mapValueOfType<int>(json, r'updatedAt'),
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        category: mapValueOfType<String>(json, r'category'),
        folderPath: mapValueOfType<String>(json, r'folderPath'),
        module: WorkflowModuleContractDto.fromJson(json[r'module']),
        permissions: WorkflowPermissionsDto.fromJson(json[r'permissions']),
        recovery: mapCastOfType<String, Object>(json, r'recovery'),
        proxy: mapCastOfType<String, Object>(json, r'proxy'),
        marketplaceLink: mapCastOfType<String, Object>(json, r'marketplaceLink'),
        sourceTemplateId: mapValueOfType<String>(json, r'sourceTemplateId'),
        sourceTemplateVersion: mapValueOfType<String>(json, r'sourceTemplateVersion'),
      );
    }
    return null;
  }

  static List<WorkflowDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WorkflowDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowDto> mapFromJson(dynamic json) {
    final map = <String, WorkflowDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowDto-objects as value to a dart map
  static Map<String, List<WorkflowDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WorkflowDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
    'version',
    'description',
  };
}

