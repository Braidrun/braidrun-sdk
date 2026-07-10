//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AgentEventDto {
  /// Returns a new [AgentEventDto] instance.
  AgentEventDto({
    required this.timestamp,
    required this.type,
    required this.category,
    this.subCategory,
    required this.summary,
    this.detail,
    this.inputTokens,
    this.outputTokens,
    this.totalTokens,
  });

  int timestamp;

  String type;

  String category;

  String? subCategory;

  String summary;

  String? detail;

  int? inputTokens;

  int? outputTokens;

  int? totalTokens;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AgentEventDto &&
    other.timestamp == timestamp &&
    other.type == type &&
    other.category == category &&
    other.subCategory == subCategory &&
    other.summary == summary &&
    other.detail == detail &&
    other.inputTokens == inputTokens &&
    other.outputTokens == outputTokens &&
    other.totalTokens == totalTokens;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (timestamp.hashCode) +
    (type.hashCode) +
    (category.hashCode) +
    (subCategory == null ? 0 : subCategory!.hashCode) +
    (summary.hashCode) +
    (detail == null ? 0 : detail!.hashCode) +
    (inputTokens == null ? 0 : inputTokens!.hashCode) +
    (outputTokens == null ? 0 : outputTokens!.hashCode) +
    (totalTokens == null ? 0 : totalTokens!.hashCode);

  @override
  String toString() => 'AgentEventDto[timestamp=$timestamp, type=$type, category=$category, subCategory=$subCategory, summary=$summary, detail=$detail, inputTokens=$inputTokens, outputTokens=$outputTokens, totalTokens=$totalTokens]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'timestamp'] = this.timestamp;
      json[r'type'] = this.type;
      json[r'category'] = this.category;
    if (this.subCategory != null) {
      json[r'subCategory'] = this.subCategory;
    } else {
      json[r'subCategory'] = null;
    }
      json[r'summary'] = this.summary;
    if (this.detail != null) {
      json[r'detail'] = this.detail;
    } else {
      json[r'detail'] = null;
    }
    if (this.inputTokens != null) {
      json[r'inputTokens'] = this.inputTokens;
    } else {
      json[r'inputTokens'] = null;
    }
    if (this.outputTokens != null) {
      json[r'outputTokens'] = this.outputTokens;
    } else {
      json[r'outputTokens'] = null;
    }
    if (this.totalTokens != null) {
      json[r'totalTokens'] = this.totalTokens;
    } else {
      json[r'totalTokens'] = null;
    }
    return json;
  }

  /// Returns a new [AgentEventDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AgentEventDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'timestamp'), 'Required key "AgentEventDto[timestamp]" is missing from JSON.');
        assert(json[r'timestamp'] != null, 'Required key "AgentEventDto[timestamp]" has a null value in JSON.');
        assert(json.containsKey(r'type'), 'Required key "AgentEventDto[type]" is missing from JSON.');
        assert(json[r'type'] != null, 'Required key "AgentEventDto[type]" has a null value in JSON.');
        assert(json.containsKey(r'category'), 'Required key "AgentEventDto[category]" is missing from JSON.');
        assert(json[r'category'] != null, 'Required key "AgentEventDto[category]" has a null value in JSON.');
        assert(json.containsKey(r'summary'), 'Required key "AgentEventDto[summary]" is missing from JSON.');
        assert(json[r'summary'] != null, 'Required key "AgentEventDto[summary]" has a null value in JSON.');
        return true;
      }());

      return AgentEventDto(
        timestamp: mapValueOfType<int>(json, r'timestamp')!,
        type: mapValueOfType<String>(json, r'type')!,
        category: mapValueOfType<String>(json, r'category')!,
        subCategory: mapValueOfType<String>(json, r'subCategory'),
        summary: mapValueOfType<String>(json, r'summary')!,
        detail: mapValueOfType<String>(json, r'detail'),
        inputTokens: mapValueOfType<int>(json, r'inputTokens'),
        outputTokens: mapValueOfType<int>(json, r'outputTokens'),
        totalTokens: mapValueOfType<int>(json, r'totalTokens'),
      );
    }
    return null;
  }

  static List<AgentEventDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AgentEventDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AgentEventDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AgentEventDto> mapFromJson(dynamic json) {
    final map = <String, AgentEventDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AgentEventDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AgentEventDto-objects as value to a dart map
  static Map<String, List<AgentEventDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AgentEventDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AgentEventDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'timestamp',
    'type',
    'category',
    'summary',
  };
}

