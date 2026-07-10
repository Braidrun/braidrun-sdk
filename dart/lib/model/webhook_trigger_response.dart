//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookTriggerResponse {
  /// Returns a new [WebhookTriggerResponse] instance.
  WebhookTriggerResponse({
    required this.executionId,
    required this.webhookId,
    required this.workflowId,
    required this.status,
    required this.startedAt,
  });

  String executionId;

  String webhookId;

  String workflowId;

  String status;

  int startedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookTriggerResponse &&
    other.executionId == executionId &&
    other.webhookId == webhookId &&
    other.workflowId == workflowId &&
    other.status == status &&
    other.startedAt == startedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (executionId.hashCode) +
    (webhookId.hashCode) +
    (workflowId.hashCode) +
    (status.hashCode) +
    (startedAt.hashCode);

  @override
  String toString() => 'WebhookTriggerResponse[executionId=$executionId, webhookId=$webhookId, workflowId=$workflowId, status=$status, startedAt=$startedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'executionId'] = this.executionId;
      json[r'webhookId'] = this.webhookId;
      json[r'workflowId'] = this.workflowId;
      json[r'status'] = this.status;
      json[r'startedAt'] = this.startedAt;
    return json;
  }

  /// Returns a new [WebhookTriggerResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookTriggerResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'executionId'), 'Required key "WebhookTriggerResponse[executionId]" is missing from JSON.');
        assert(json[r'executionId'] != null, 'Required key "WebhookTriggerResponse[executionId]" has a null value in JSON.');
        assert(json.containsKey(r'webhookId'), 'Required key "WebhookTriggerResponse[webhookId]" is missing from JSON.');
        assert(json[r'webhookId'] != null, 'Required key "WebhookTriggerResponse[webhookId]" has a null value in JSON.');
        assert(json.containsKey(r'workflowId'), 'Required key "WebhookTriggerResponse[workflowId]" is missing from JSON.');
        assert(json[r'workflowId'] != null, 'Required key "WebhookTriggerResponse[workflowId]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "WebhookTriggerResponse[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "WebhookTriggerResponse[status]" has a null value in JSON.');
        assert(json.containsKey(r'startedAt'), 'Required key "WebhookTriggerResponse[startedAt]" is missing from JSON.');
        assert(json[r'startedAt'] != null, 'Required key "WebhookTriggerResponse[startedAt]" has a null value in JSON.');
        return true;
      }());

      return WebhookTriggerResponse(
        executionId: mapValueOfType<String>(json, r'executionId')!,
        webhookId: mapValueOfType<String>(json, r'webhookId')!,
        workflowId: mapValueOfType<String>(json, r'workflowId')!,
        status: mapValueOfType<String>(json, r'status')!,
        startedAt: mapValueOfType<int>(json, r'startedAt')!,
      );
    }
    return null;
  }

  static List<WebhookTriggerResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookTriggerResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookTriggerResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookTriggerResponse> mapFromJson(dynamic json) {
    final map = <String, WebhookTriggerResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookTriggerResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookTriggerResponse-objects as value to a dart map
  static Map<String, List<WebhookTriggerResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookTriggerResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookTriggerResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'executionId',
    'webhookId',
    'workflowId',
    'status',
    'startedAt',
  };
}

