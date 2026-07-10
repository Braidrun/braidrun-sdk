//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookStatsPoint {
  /// Returns a new [WebhookStatsPoint] instance.
  WebhookStatsPoint({
    required this.bucketStart,
    required this.bucketEnd,
    required this.total,
    required this.succeeded,
    required this.failed,
  });

  int bucketStart;

  int bucketEnd;

  int total;

  int succeeded;

  int failed;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookStatsPoint &&
    other.bucketStart == bucketStart &&
    other.bucketEnd == bucketEnd &&
    other.total == total &&
    other.succeeded == succeeded &&
    other.failed == failed;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (bucketStart.hashCode) +
    (bucketEnd.hashCode) +
    (total.hashCode) +
    (succeeded.hashCode) +
    (failed.hashCode);

  @override
  String toString() => 'WebhookStatsPoint[bucketStart=$bucketStart, bucketEnd=$bucketEnd, total=$total, succeeded=$succeeded, failed=$failed]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'bucketStart'] = this.bucketStart;
      json[r'bucketEnd'] = this.bucketEnd;
      json[r'total'] = this.total;
      json[r'succeeded'] = this.succeeded;
      json[r'failed'] = this.failed;
    return json;
  }

  /// Returns a new [WebhookStatsPoint] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookStatsPoint? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'bucketStart'), 'Required key "WebhookStatsPoint[bucketStart]" is missing from JSON.');
        assert(json[r'bucketStart'] != null, 'Required key "WebhookStatsPoint[bucketStart]" has a null value in JSON.');
        assert(json.containsKey(r'bucketEnd'), 'Required key "WebhookStatsPoint[bucketEnd]" is missing from JSON.');
        assert(json[r'bucketEnd'] != null, 'Required key "WebhookStatsPoint[bucketEnd]" has a null value in JSON.');
        assert(json.containsKey(r'total'), 'Required key "WebhookStatsPoint[total]" is missing from JSON.');
        assert(json[r'total'] != null, 'Required key "WebhookStatsPoint[total]" has a null value in JSON.');
        assert(json.containsKey(r'succeeded'), 'Required key "WebhookStatsPoint[succeeded]" is missing from JSON.');
        assert(json[r'succeeded'] != null, 'Required key "WebhookStatsPoint[succeeded]" has a null value in JSON.');
        assert(json.containsKey(r'failed'), 'Required key "WebhookStatsPoint[failed]" is missing from JSON.');
        assert(json[r'failed'] != null, 'Required key "WebhookStatsPoint[failed]" has a null value in JSON.');
        return true;
      }());

      return WebhookStatsPoint(
        bucketStart: mapValueOfType<int>(json, r'bucketStart')!,
        bucketEnd: mapValueOfType<int>(json, r'bucketEnd')!,
        total: mapValueOfType<int>(json, r'total')!,
        succeeded: mapValueOfType<int>(json, r'succeeded')!,
        failed: mapValueOfType<int>(json, r'failed')!,
      );
    }
    return null;
  }

  static List<WebhookStatsPoint> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookStatsPoint>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookStatsPoint.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookStatsPoint> mapFromJson(dynamic json) {
    final map = <String, WebhookStatsPoint>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookStatsPoint.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookStatsPoint-objects as value to a dart map
  static Map<String, List<WebhookStatsPoint>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookStatsPoint>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookStatsPoint.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'bucketStart',
    'bucketEnd',
    'total',
    'succeeded',
    'failed',
  };
}

