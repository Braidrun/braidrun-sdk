//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookStatsBreakdownItem {
  /// Returns a new [WebhookStatsBreakdownItem] instance.
  WebhookStatsBreakdownItem({
    required this.key,
    required this.label,
    required this.count,
    required this.percentage,
  });

  String key;

  String label;

  int count;

  double percentage;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookStatsBreakdownItem &&
    other.key == key &&
    other.label == label &&
    other.count == count &&
    other.percentage == percentage;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (key.hashCode) +
    (label.hashCode) +
    (count.hashCode) +
    (percentage.hashCode);

  @override
  String toString() => 'WebhookStatsBreakdownItem[key=$key, label=$label, count=$count, percentage=$percentage]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'key'] = this.key;
      json[r'label'] = this.label;
      json[r'count'] = this.count;
      json[r'percentage'] = this.percentage;
    return json;
  }

  /// Returns a new [WebhookStatsBreakdownItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookStatsBreakdownItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'key'), 'Required key "WebhookStatsBreakdownItem[key]" is missing from JSON.');
        assert(json[r'key'] != null, 'Required key "WebhookStatsBreakdownItem[key]" has a null value in JSON.');
        assert(json.containsKey(r'label'), 'Required key "WebhookStatsBreakdownItem[label]" is missing from JSON.');
        assert(json[r'label'] != null, 'Required key "WebhookStatsBreakdownItem[label]" has a null value in JSON.');
        assert(json.containsKey(r'count'), 'Required key "WebhookStatsBreakdownItem[count]" is missing from JSON.');
        assert(json[r'count'] != null, 'Required key "WebhookStatsBreakdownItem[count]" has a null value in JSON.');
        assert(json.containsKey(r'percentage'), 'Required key "WebhookStatsBreakdownItem[percentage]" is missing from JSON.');
        assert(json[r'percentage'] != null, 'Required key "WebhookStatsBreakdownItem[percentage]" has a null value in JSON.');
        return true;
      }());

      return WebhookStatsBreakdownItem(
        key: mapValueOfType<String>(json, r'key')!,
        label: mapValueOfType<String>(json, r'label')!,
        count: mapValueOfType<int>(json, r'count')!,
        percentage: mapValueOfType<double>(json, r'percentage')!,
      );
    }
    return null;
  }

  static List<WebhookStatsBreakdownItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookStatsBreakdownItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookStatsBreakdownItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookStatsBreakdownItem> mapFromJson(dynamic json) {
    final map = <String, WebhookStatsBreakdownItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookStatsBreakdownItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookStatsBreakdownItem-objects as value to a dart map
  static Map<String, List<WebhookStatsBreakdownItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookStatsBreakdownItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookStatsBreakdownItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'key',
    'label',
    'count',
    'percentage',
  };
}

