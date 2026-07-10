//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CreateWebhookRequest {
  /// Returns a new [CreateWebhookRequest] instance.
  CreateWebhookRequest({
    required this.workflowId,
    required this.name,
    this.description,
    this.secretKey,
    this.apiKeyId,
    this.enabled,
    this.allowedSourceIps = const [],
    this.variableMapping = const {},
  });

  String workflowId;

  String name;

  String? description;

  /// Legacy HMAC secret. Prefer `apiKeyId`.
  String? secretKey;

  /// Bind the webhook to this API key (preferred).
  String? apiKeyId;

  bool? enabled;

  List<String> allowedSourceIps;

  /// A map of string keys to string values.
  Map<String, String> variableMapping;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateWebhookRequest &&
    other.workflowId == workflowId &&
    other.name == name &&
    other.description == description &&
    other.secretKey == secretKey &&
    other.apiKeyId == apiKeyId &&
    other.enabled == enabled &&
    _deepEquality.equals(other.allowedSourceIps, allowedSourceIps) &&
    _deepEquality.equals(other.variableMapping, variableMapping);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workflowId.hashCode) +
    (name.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (secretKey == null ? 0 : secretKey!.hashCode) +
    (apiKeyId == null ? 0 : apiKeyId!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (allowedSourceIps.hashCode) +
    (variableMapping.hashCode);

  @override
  String toString() => 'CreateWebhookRequest[workflowId=$workflowId, name=$name, description=$description, secretKey=$secretKey, apiKeyId=$apiKeyId, enabled=$enabled, allowedSourceIps=$allowedSourceIps, variableMapping=$variableMapping]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'workflowId'] = this.workflowId;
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
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
      json[r'allowedSourceIps'] = this.allowedSourceIps;
      json[r'variableMapping'] = this.variableMapping;
    return json;
  }

  /// Returns a new [CreateWebhookRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateWebhookRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'workflowId'), 'Required key "CreateWebhookRequest[workflowId]" is missing from JSON.');
        assert(json[r'workflowId'] != null, 'Required key "CreateWebhookRequest[workflowId]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "CreateWebhookRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "CreateWebhookRequest[name]" has a null value in JSON.');
        return true;
      }());

      return CreateWebhookRequest(
        workflowId: mapValueOfType<String>(json, r'workflowId')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description'),
        secretKey: mapValueOfType<String>(json, r'secretKey'),
        apiKeyId: mapValueOfType<String>(json, r'apiKeyId'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        allowedSourceIps: json[r'allowedSourceIps'] is Iterable
            ? (json[r'allowedSourceIps'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        variableMapping: mapCastOfType<String, String>(json, r'variableMapping') ?? const {},
      );
    }
    return null;
  }

  static List<CreateWebhookRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateWebhookRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateWebhookRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateWebhookRequest> mapFromJson(dynamic json) {
    final map = <String, CreateWebhookRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateWebhookRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateWebhookRequest-objects as value to a dart map
  static Map<String, List<CreateWebhookRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateWebhookRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateWebhookRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'workflowId',
    'name',
  };
}

