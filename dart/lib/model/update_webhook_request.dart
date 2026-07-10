//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class UpdateWebhookRequest {
  /// Returns a new [UpdateWebhookRequest] instance.
  UpdateWebhookRequest({
    this.name,
    this.description,
    this.secretKey,
    this.apiKeyId,
    this.clearApiKeyId,
    this.enabled,
    this.allowedSourceIps = const [],
    this.variableMapping = const {},
  });

  String? name;

  String? description;

  String? secretKey;

  String? apiKeyId;

  /// Pass `true` to clear `apiKeyId` and switch to legacy HMAC auth.
  bool? clearApiKeyId;

  bool? enabled;

  List<String>? allowedSourceIps;

  Map<String, String>? variableMapping;

  @override
  bool operator ==(Object other) => identical(this, other) || other is UpdateWebhookRequest &&
    other.name == name &&
    other.description == description &&
    other.secretKey == secretKey &&
    other.apiKeyId == apiKeyId &&
    other.clearApiKeyId == clearApiKeyId &&
    other.enabled == enabled &&
    _deepEquality.equals(other.allowedSourceIps, allowedSourceIps) &&
    _deepEquality.equals(other.variableMapping, variableMapping);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name == null ? 0 : name!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (secretKey == null ? 0 : secretKey!.hashCode) +
    (apiKeyId == null ? 0 : apiKeyId!.hashCode) +
    (clearApiKeyId == null ? 0 : clearApiKeyId!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (allowedSourceIps == null ? 0 : allowedSourceIps!.hashCode) +
    (variableMapping == null ? 0 : variableMapping!.hashCode);

  @override
  String toString() => 'UpdateWebhookRequest[name=$name, description=$description, secretKey=$secretKey, apiKeyId=$apiKeyId, clearApiKeyId=$clearApiKeyId, enabled=$enabled, allowedSourceIps=$allowedSourceIps, variableMapping=$variableMapping]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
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
    if (this.clearApiKeyId != null) {
      json[r'clearApiKeyId'] = this.clearApiKeyId;
    } else {
      json[r'clearApiKeyId'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.allowedSourceIps != null) {
      json[r'allowedSourceIps'] = this.allowedSourceIps;
    } else {
      json[r'allowedSourceIps'] = null;
    }
    if (this.variableMapping != null) {
      json[r'variableMapping'] = this.variableMapping;
    } else {
      json[r'variableMapping'] = null;
    }
    return json;
  }

  /// Returns a new [UpdateWebhookRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UpdateWebhookRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return UpdateWebhookRequest(
        name: mapValueOfType<String>(json, r'name'),
        description: mapValueOfType<String>(json, r'description'),
        secretKey: mapValueOfType<String>(json, r'secretKey'),
        apiKeyId: mapValueOfType<String>(json, r'apiKeyId'),
        clearApiKeyId: mapValueOfType<bool>(json, r'clearApiKeyId'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        allowedSourceIps: json[r'allowedSourceIps'] is Iterable
            ? (json[r'allowedSourceIps'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        variableMapping: mapCastOfType<String, String>(json, r'variableMapping') ?? const {},
      );
    }
    return null;
  }

  static List<UpdateWebhookRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UpdateWebhookRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UpdateWebhookRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UpdateWebhookRequest> mapFromJson(dynamic json) {
    final map = <String, UpdateWebhookRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UpdateWebhookRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UpdateWebhookRequest-objects as value to a dart map
  static Map<String, List<UpdateWebhookRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<UpdateWebhookRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UpdateWebhookRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

