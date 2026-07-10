//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookStatsRecentEvent {
  /// Returns a new [WebhookStatsRecentEvent] instance.
  WebhookStatsRecentEvent({
    required this.id,
    required this.createdAt,
    required this.outcome,
    this.statusCode,
    this.message,
    this.failureReason,
    this.executionId,
    this.durationMs,
    this.payloadBytes,
    this.clientIp,
    this.userAgent,
    this.requestId,
    this.eventType,
    this.authMode,
  });

  String id;

  int createdAt;

  String outcome;

  int? statusCode;

  String? message;

  String? failureReason;

  String? executionId;

  int? durationMs;

  int? payloadBytes;

  String? clientIp;

  String? userAgent;

  String? requestId;

  String? eventType;

  String? authMode;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookStatsRecentEvent &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.outcome == outcome &&
    other.statusCode == statusCode &&
    other.message == message &&
    other.failureReason == failureReason &&
    other.executionId == executionId &&
    other.durationMs == durationMs &&
    other.payloadBytes == payloadBytes &&
    other.clientIp == clientIp &&
    other.userAgent == userAgent &&
    other.requestId == requestId &&
    other.eventType == eventType &&
    other.authMode == authMode;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (outcome.hashCode) +
    (statusCode == null ? 0 : statusCode!.hashCode) +
    (message == null ? 0 : message!.hashCode) +
    (failureReason == null ? 0 : failureReason!.hashCode) +
    (executionId == null ? 0 : executionId!.hashCode) +
    (durationMs == null ? 0 : durationMs!.hashCode) +
    (payloadBytes == null ? 0 : payloadBytes!.hashCode) +
    (clientIp == null ? 0 : clientIp!.hashCode) +
    (userAgent == null ? 0 : userAgent!.hashCode) +
    (requestId == null ? 0 : requestId!.hashCode) +
    (eventType == null ? 0 : eventType!.hashCode) +
    (authMode == null ? 0 : authMode!.hashCode);

  @override
  String toString() => 'WebhookStatsRecentEvent[id=$id, createdAt=$createdAt, outcome=$outcome, statusCode=$statusCode, message=$message, failureReason=$failureReason, executionId=$executionId, durationMs=$durationMs, payloadBytes=$payloadBytes, clientIp=$clientIp, userAgent=$userAgent, requestId=$requestId, eventType=$eventType, authMode=$authMode]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'createdAt'] = this.createdAt;
      json[r'outcome'] = this.outcome;
    if (this.statusCode != null) {
      json[r'statusCode'] = this.statusCode;
    } else {
      json[r'statusCode'] = null;
    }
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
    if (this.failureReason != null) {
      json[r'failureReason'] = this.failureReason;
    } else {
      json[r'failureReason'] = null;
    }
    if (this.executionId != null) {
      json[r'executionId'] = this.executionId;
    } else {
      json[r'executionId'] = null;
    }
    if (this.durationMs != null) {
      json[r'durationMs'] = this.durationMs;
    } else {
      json[r'durationMs'] = null;
    }
    if (this.payloadBytes != null) {
      json[r'payloadBytes'] = this.payloadBytes;
    } else {
      json[r'payloadBytes'] = null;
    }
    if (this.clientIp != null) {
      json[r'clientIp'] = this.clientIp;
    } else {
      json[r'clientIp'] = null;
    }
    if (this.userAgent != null) {
      json[r'userAgent'] = this.userAgent;
    } else {
      json[r'userAgent'] = null;
    }
    if (this.requestId != null) {
      json[r'requestId'] = this.requestId;
    } else {
      json[r'requestId'] = null;
    }
    if (this.eventType != null) {
      json[r'eventType'] = this.eventType;
    } else {
      json[r'eventType'] = null;
    }
    if (this.authMode != null) {
      json[r'authMode'] = this.authMode;
    } else {
      json[r'authMode'] = null;
    }
    return json;
  }

  /// Returns a new [WebhookStatsRecentEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookStatsRecentEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "WebhookStatsRecentEvent[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WebhookStatsRecentEvent[id]" has a null value in JSON.');
        assert(json.containsKey(r'createdAt'), 'Required key "WebhookStatsRecentEvent[createdAt]" is missing from JSON.');
        assert(json[r'createdAt'] != null, 'Required key "WebhookStatsRecentEvent[createdAt]" has a null value in JSON.');
        assert(json.containsKey(r'outcome'), 'Required key "WebhookStatsRecentEvent[outcome]" is missing from JSON.');
        assert(json[r'outcome'] != null, 'Required key "WebhookStatsRecentEvent[outcome]" has a null value in JSON.');
        return true;
      }());

      return WebhookStatsRecentEvent(
        id: mapValueOfType<String>(json, r'id')!,
        createdAt: mapValueOfType<int>(json, r'createdAt')!,
        outcome: mapValueOfType<String>(json, r'outcome')!,
        statusCode: mapValueOfType<int>(json, r'statusCode'),
        message: mapValueOfType<String>(json, r'message'),
        failureReason: mapValueOfType<String>(json, r'failureReason'),
        executionId: mapValueOfType<String>(json, r'executionId'),
        durationMs: mapValueOfType<int>(json, r'durationMs'),
        payloadBytes: mapValueOfType<int>(json, r'payloadBytes'),
        clientIp: mapValueOfType<String>(json, r'clientIp'),
        userAgent: mapValueOfType<String>(json, r'userAgent'),
        requestId: mapValueOfType<String>(json, r'requestId'),
        eventType: mapValueOfType<String>(json, r'eventType'),
        authMode: mapValueOfType<String>(json, r'authMode'),
      );
    }
    return null;
  }

  static List<WebhookStatsRecentEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookStatsRecentEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookStatsRecentEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookStatsRecentEvent> mapFromJson(dynamic json) {
    final map = <String, WebhookStatsRecentEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookStatsRecentEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookStatsRecentEvent-objects as value to a dart map
  static Map<String, List<WebhookStatsRecentEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookStatsRecentEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookStatsRecentEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'createdAt',
    'outcome',
  };
}

