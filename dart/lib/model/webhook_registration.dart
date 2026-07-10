//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookRegistration {
  /// Returns a new [WebhookRegistration] instance.
  WebhookRegistration({
    required this.id,
    required this.workflowId,
    required this.ownerId,
    required this.name,
    this.description,
    this.secretKey,
    this.apiKeyId,
    required this.enabled,
    this.allowedSourceIps = const [],
    this.variableMapping,
    this.createdAt,
    this.updatedAt,
    this.lastTriggeredAt,
    this.triggerCount,
  });

  String id;

  String workflowId;

  String ownerId;

  String name;

  String? description;

  /// Legacy HMAC-SHA256 shared secret (null for API-key webhooks).
  String? secretKey;

  /// Id of the bound API key. Trigger requests authenticate as this key (which must carry scope `WEBHOOK_TRIGGER`). Null = legacy HMAC mode. 
  String? apiKeyId;

  bool enabled;

  /// Source IP allow-list (exact IPs or CIDR ranges). Empty = no restriction.
  List<String> allowedSourceIps;

  /// Maps payload fields to workflow input variables.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Map<String, String>? variableMapping;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? createdAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? updatedAt;

  int? lastTriggeredAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? triggerCount;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookRegistration &&
    other.id == id &&
    other.workflowId == workflowId &&
    other.ownerId == ownerId &&
    other.name == name &&
    other.description == description &&
    other.secretKey == secretKey &&
    other.apiKeyId == apiKeyId &&
    other.enabled == enabled &&
    _deepEquality.equals(other.allowedSourceIps, allowedSourceIps) &&
    _deepEquality.equals(other.variableMapping, variableMapping) &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.lastTriggeredAt == lastTriggeredAt &&
    other.triggerCount == triggerCount;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workflowId.hashCode) +
    (ownerId.hashCode) +
    (name.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (secretKey == null ? 0 : secretKey!.hashCode) +
    (apiKeyId == null ? 0 : apiKeyId!.hashCode) +
    (enabled.hashCode) +
    (allowedSourceIps.hashCode) +
    (variableMapping == null ? 0 : variableMapping!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (lastTriggeredAt == null ? 0 : lastTriggeredAt!.hashCode) +
    (triggerCount == null ? 0 : triggerCount!.hashCode);

  @override
  String toString() => 'WebhookRegistration[id=$id, workflowId=$workflowId, ownerId=$ownerId, name=$name, description=$description, secretKey=$secretKey, apiKeyId=$apiKeyId, enabled=$enabled, allowedSourceIps=$allowedSourceIps, variableMapping=$variableMapping, createdAt=$createdAt, updatedAt=$updatedAt, lastTriggeredAt=$lastTriggeredAt, triggerCount=$triggerCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workflowId'] = this.workflowId;
      json[r'ownerId'] = this.ownerId;
      json[r'name'] = this.name;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.secretKey != null) {
      json[r'secretKey'] = this.secretKey;
    } else {
      json[r'secretKey'] = null;
    }
    if (this.apiKeyId != null) {
      json[r'apiKeyId'] = this.apiKeyId;
    } else {
      json[r'apiKeyId'] = null;
    }
      json[r'enabled'] = this.enabled;
      json[r'allowedSourceIps'] = this.allowedSourceIps;
    if (this.variableMapping != null) {
      json[r'variableMapping'] = this.variableMapping;
    } else {
      json[r'variableMapping'] = null;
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
    if (this.lastTriggeredAt != null) {
      json[r'lastTriggeredAt'] = this.lastTriggeredAt;
    } else {
      json[r'lastTriggeredAt'] = null;
    }
    if (this.triggerCount != null) {
      json[r'triggerCount'] = this.triggerCount;
    } else {
      json[r'triggerCount'] = null;
    }
    return json;
  }

  /// Returns a new [WebhookRegistration] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookRegistration? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "WebhookRegistration[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WebhookRegistration[id]" has a null value in JSON.');
        assert(json.containsKey(r'workflowId'), 'Required key "WebhookRegistration[workflowId]" is missing from JSON.');
        assert(json[r'workflowId'] != null, 'Required key "WebhookRegistration[workflowId]" has a null value in JSON.');
        assert(json.containsKey(r'ownerId'), 'Required key "WebhookRegistration[ownerId]" is missing from JSON.');
        assert(json[r'ownerId'] != null, 'Required key "WebhookRegistration[ownerId]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "WebhookRegistration[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "WebhookRegistration[name]" has a null value in JSON.');
        assert(json.containsKey(r'enabled'), 'Required key "WebhookRegistration[enabled]" is missing from JSON.');
        assert(json[r'enabled'] != null, 'Required key "WebhookRegistration[enabled]" has a null value in JSON.');
        return true;
      }());

      return WebhookRegistration(
        id: mapValueOfType<String>(json, r'id')!,
        workflowId: mapValueOfType<String>(json, r'workflowId')!,
        ownerId: mapValueOfType<String>(json, r'ownerId')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description'),
        secretKey: mapValueOfType<String>(json, r'secretKey'),
        apiKeyId: mapValueOfType<String>(json, r'apiKeyId'),
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        allowedSourceIps: json[r'allowedSourceIps'] is Iterable
            ? (json[r'allowedSourceIps'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        variableMapping: mapCastOfType<String, String>(json, r'variableMapping'),
        createdAt: mapValueOfType<int>(json, r'createdAt'),
        updatedAt: mapValueOfType<int>(json, r'updatedAt'),
        lastTriggeredAt: mapValueOfType<int>(json, r'lastTriggeredAt'),
        triggerCount: mapValueOfType<int>(json, r'triggerCount'),
      );
    }
    return null;
  }

  static List<WebhookRegistration> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookRegistration>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookRegistration.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookRegistration> mapFromJson(dynamic json) {
    final map = <String, WebhookRegistration>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookRegistration.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookRegistration-objects as value to a dart map
  static Map<String, List<WebhookRegistration>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookRegistration>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookRegistration.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workflowId',
    'ownerId',
    'name',
    'enabled',
  };
}

