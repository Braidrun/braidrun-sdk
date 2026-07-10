//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookStatsResponse {
  /// Returns a new [WebhookStatsResponse] instance.
  WebhookStatsResponse({
    required this.range,
    required this.granularity,
    required this.from,
    required this.to,
    required this.total,
    required this.succeeded,
    required this.failed,
    required this.successRate,
    required this.failureRate,
    required this.lifetimeTotal,
    this.lastTriggeredAt,
    this.avgDurationMs,
    this.p95DurationMs,
    this.avgPayloadBytes,
    this.peakBucket,
    this.points = const [],
    this.failuresByReason = const [],
    this.statusCodes = const [],
    this.authModes = const [],
    this.topClientIps = const [],
    this.topUserAgents = const [],
    this.recentEvents = const [],
  });

  /// The reported window key (e.g. `7d`).
  String range;

  /// The bucket size (e.g. `day`).
  String granularity;

  int from;

  int to;

  int total;

  int succeeded;

  int failed;

  double successRate;

  double failureRate;

  int lifetimeTotal;

  int? lastTriggeredAt;

  double? avgDurationMs;

  int? p95DurationMs;

  double? avgPayloadBytes;

  WebhookStatsPoint? peakBucket;

  List<WebhookStatsPoint> points;

  List<WebhookStatsBreakdownItem> failuresByReason;

  List<WebhookStatsBreakdownItem> statusCodes;

  List<WebhookStatsBreakdownItem> authModes;

  List<WebhookStatsBreakdownItem> topClientIps;

  List<WebhookStatsBreakdownItem> topUserAgents;

  List<WebhookStatsRecentEvent> recentEvents;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookStatsResponse &&
    other.range == range &&
    other.granularity == granularity &&
    other.from == from &&
    other.to == to &&
    other.total == total &&
    other.succeeded == succeeded &&
    other.failed == failed &&
    other.successRate == successRate &&
    other.failureRate == failureRate &&
    other.lifetimeTotal == lifetimeTotal &&
    other.lastTriggeredAt == lastTriggeredAt &&
    other.avgDurationMs == avgDurationMs &&
    other.p95DurationMs == p95DurationMs &&
    other.avgPayloadBytes == avgPayloadBytes &&
    other.peakBucket == peakBucket &&
    _deepEquality.equals(other.points, points) &&
    _deepEquality.equals(other.failuresByReason, failuresByReason) &&
    _deepEquality.equals(other.statusCodes, statusCodes) &&
    _deepEquality.equals(other.authModes, authModes) &&
    _deepEquality.equals(other.topClientIps, topClientIps) &&
    _deepEquality.equals(other.topUserAgents, topUserAgents) &&
    _deepEquality.equals(other.recentEvents, recentEvents);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (range.hashCode) +
    (granularity.hashCode) +
    (from.hashCode) +
    (to.hashCode) +
    (total.hashCode) +
    (succeeded.hashCode) +
    (failed.hashCode) +
    (successRate.hashCode) +
    (failureRate.hashCode) +
    (lifetimeTotal.hashCode) +
    (lastTriggeredAt == null ? 0 : lastTriggeredAt!.hashCode) +
    (avgDurationMs == null ? 0 : avgDurationMs!.hashCode) +
    (p95DurationMs == null ? 0 : p95DurationMs!.hashCode) +
    (avgPayloadBytes == null ? 0 : avgPayloadBytes!.hashCode) +
    (peakBucket == null ? 0 : peakBucket!.hashCode) +
    (points.hashCode) +
    (failuresByReason.hashCode) +
    (statusCodes.hashCode) +
    (authModes.hashCode) +
    (topClientIps.hashCode) +
    (topUserAgents.hashCode) +
    (recentEvents.hashCode);

  @override
  String toString() => 'WebhookStatsResponse[range=$range, granularity=$granularity, from=$from, to=$to, total=$total, succeeded=$succeeded, failed=$failed, successRate=$successRate, failureRate=$failureRate, lifetimeTotal=$lifetimeTotal, lastTriggeredAt=$lastTriggeredAt, avgDurationMs=$avgDurationMs, p95DurationMs=$p95DurationMs, avgPayloadBytes=$avgPayloadBytes, peakBucket=$peakBucket, points=$points, failuresByReason=$failuresByReason, statusCodes=$statusCodes, authModes=$authModes, topClientIps=$topClientIps, topUserAgents=$topUserAgents, recentEvents=$recentEvents]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'range'] = this.range;
      json[r'granularity'] = this.granularity;
      json[r'from'] = this.from;
      json[r'to'] = this.to;
      json[r'total'] = this.total;
      json[r'succeeded'] = this.succeeded;
      json[r'failed'] = this.failed;
      json[r'successRate'] = this.successRate;
      json[r'failureRate'] = this.failureRate;
      json[r'lifetimeTotal'] = this.lifetimeTotal;
    if (this.lastTriggeredAt != null) {
      json[r'lastTriggeredAt'] = this.lastTriggeredAt;
    } else {
      json[r'lastTriggeredAt'] = null;
    }
    if (this.avgDurationMs != null) {
      json[r'avgDurationMs'] = this.avgDurationMs;
    } else {
      json[r'avgDurationMs'] = null;
    }
    if (this.p95DurationMs != null) {
      json[r'p95DurationMs'] = this.p95DurationMs;
    } else {
      json[r'p95DurationMs'] = null;
    }
    if (this.avgPayloadBytes != null) {
      json[r'avgPayloadBytes'] = this.avgPayloadBytes;
    } else {
      json[r'avgPayloadBytes'] = null;
    }
    if (this.peakBucket != null) {
      json[r'peakBucket'] = this.peakBucket;
    } else {
      json[r'peakBucket'] = null;
    }
      json[r'points'] = this.points;
      json[r'failuresByReason'] = this.failuresByReason;
      json[r'statusCodes'] = this.statusCodes;
      json[r'authModes'] = this.authModes;
      json[r'topClientIps'] = this.topClientIps;
      json[r'topUserAgents'] = this.topUserAgents;
      json[r'recentEvents'] = this.recentEvents;
    return json;
  }

  /// Returns a new [WebhookStatsResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookStatsResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'range'), 'Required key "WebhookStatsResponse[range]" is missing from JSON.');
        assert(json[r'range'] != null, 'Required key "WebhookStatsResponse[range]" has a null value in JSON.');
        assert(json.containsKey(r'granularity'), 'Required key "WebhookStatsResponse[granularity]" is missing from JSON.');
        assert(json[r'granularity'] != null, 'Required key "WebhookStatsResponse[granularity]" has a null value in JSON.');
        assert(json.containsKey(r'from'), 'Required key "WebhookStatsResponse[from]" is missing from JSON.');
        assert(json[r'from'] != null, 'Required key "WebhookStatsResponse[from]" has a null value in JSON.');
        assert(json.containsKey(r'to'), 'Required key "WebhookStatsResponse[to]" is missing from JSON.');
        assert(json[r'to'] != null, 'Required key "WebhookStatsResponse[to]" has a null value in JSON.');
        assert(json.containsKey(r'total'), 'Required key "WebhookStatsResponse[total]" is missing from JSON.');
        assert(json[r'total'] != null, 'Required key "WebhookStatsResponse[total]" has a null value in JSON.');
        assert(json.containsKey(r'succeeded'), 'Required key "WebhookStatsResponse[succeeded]" is missing from JSON.');
        assert(json[r'succeeded'] != null, 'Required key "WebhookStatsResponse[succeeded]" has a null value in JSON.');
        assert(json.containsKey(r'failed'), 'Required key "WebhookStatsResponse[failed]" is missing from JSON.');
        assert(json[r'failed'] != null, 'Required key "WebhookStatsResponse[failed]" has a null value in JSON.');
        assert(json.containsKey(r'successRate'), 'Required key "WebhookStatsResponse[successRate]" is missing from JSON.');
        assert(json[r'successRate'] != null, 'Required key "WebhookStatsResponse[successRate]" has a null value in JSON.');
        assert(json.containsKey(r'failureRate'), 'Required key "WebhookStatsResponse[failureRate]" is missing from JSON.');
        assert(json[r'failureRate'] != null, 'Required key "WebhookStatsResponse[failureRate]" has a null value in JSON.');
        assert(json.containsKey(r'lifetimeTotal'), 'Required key "WebhookStatsResponse[lifetimeTotal]" is missing from JSON.');
        assert(json[r'lifetimeTotal'] != null, 'Required key "WebhookStatsResponse[lifetimeTotal]" has a null value in JSON.');
        assert(json.containsKey(r'points'), 'Required key "WebhookStatsResponse[points]" is missing from JSON.');
        assert(json[r'points'] != null, 'Required key "WebhookStatsResponse[points]" has a null value in JSON.');
        return true;
      }());

      return WebhookStatsResponse(
        range: mapValueOfType<String>(json, r'range')!,
        granularity: mapValueOfType<String>(json, r'granularity')!,
        from: mapValueOfType<int>(json, r'from')!,
        to: mapValueOfType<int>(json, r'to')!,
        total: mapValueOfType<int>(json, r'total')!,
        succeeded: mapValueOfType<int>(json, r'succeeded')!,
        failed: mapValueOfType<int>(json, r'failed')!,
        successRate: mapValueOfType<double>(json, r'successRate')!,
        failureRate: mapValueOfType<double>(json, r'failureRate')!,
        lifetimeTotal: mapValueOfType<int>(json, r'lifetimeTotal')!,
        lastTriggeredAt: mapValueOfType<int>(json, r'lastTriggeredAt'),
        avgDurationMs: mapValueOfType<double>(json, r'avgDurationMs'),
        p95DurationMs: mapValueOfType<int>(json, r'p95DurationMs'),
        avgPayloadBytes: mapValueOfType<double>(json, r'avgPayloadBytes'),
        peakBucket: WebhookStatsPoint.fromJson(json[r'peakBucket']),
        points: WebhookStatsPoint.listFromJson(json[r'points']),
        failuresByReason: WebhookStatsBreakdownItem.listFromJson(json[r'failuresByReason']),
        statusCodes: WebhookStatsBreakdownItem.listFromJson(json[r'statusCodes']),
        authModes: WebhookStatsBreakdownItem.listFromJson(json[r'authModes']),
        topClientIps: WebhookStatsBreakdownItem.listFromJson(json[r'topClientIps']),
        topUserAgents: WebhookStatsBreakdownItem.listFromJson(json[r'topUserAgents']),
        recentEvents: WebhookStatsRecentEvent.listFromJson(json[r'recentEvents']),
      );
    }
    return null;
  }

  static List<WebhookStatsResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookStatsResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookStatsResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookStatsResponse> mapFromJson(dynamic json) {
    final map = <String, WebhookStatsResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookStatsResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookStatsResponse-objects as value to a dart map
  static Map<String, List<WebhookStatsResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookStatsResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookStatsResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'range',
    'granularity',
    'from',
    'to',
    'total',
    'succeeded',
    'failed',
    'successRate',
    'failureRate',
    'lifetimeTotal',
    'points',
  };
}

