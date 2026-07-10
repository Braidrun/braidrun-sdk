//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ExecutionExternalMessageSummaryDto {
  /// Returns a new [ExecutionExternalMessageSummaryDto] instance.
  ExecutionExternalMessageSummaryDto({
    this.count,
    this.services = const [],
    this.latestService,
    this.latestDirection,
    this.latestContent,
    this.latestAt,
    this.latestStepName,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? count;

  List<String> services;

  String? latestService;

  String? latestDirection;

  String? latestContent;

  int? latestAt;

  String? latestStepName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ExecutionExternalMessageSummaryDto &&
    other.count == count &&
    _deepEquality.equals(other.services, services) &&
    other.latestService == latestService &&
    other.latestDirection == latestDirection &&
    other.latestContent == latestContent &&
    other.latestAt == latestAt &&
    other.latestStepName == latestStepName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (count == null ? 0 : count!.hashCode) +
    (services.hashCode) +
    (latestService == null ? 0 : latestService!.hashCode) +
    (latestDirection == null ? 0 : latestDirection!.hashCode) +
    (latestContent == null ? 0 : latestContent!.hashCode) +
    (latestAt == null ? 0 : latestAt!.hashCode) +
    (latestStepName == null ? 0 : latestStepName!.hashCode);

  @override
  String toString() => 'ExecutionExternalMessageSummaryDto[count=$count, services=$services, latestService=$latestService, latestDirection=$latestDirection, latestContent=$latestContent, latestAt=$latestAt, latestStepName=$latestStepName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.count != null) {
      json[r'count'] = this.count;
    } else {
      json[r'count'] = null;
    }
      json[r'services'] = this.services;
    if (this.latestService != null) {
      json[r'latestService'] = this.latestService;
    } else {
      json[r'latestService'] = null;
    }
    if (this.latestDirection != null) {
      json[r'latestDirection'] = this.latestDirection;
    } else {
      json[r'latestDirection'] = null;
    }
    if (this.latestContent != null) {
      json[r'latestContent'] = this.latestContent;
    } else {
      json[r'latestContent'] = null;
    }
    if (this.latestAt != null) {
      json[r'latestAt'] = this.latestAt;
    } else {
      json[r'latestAt'] = null;
    }
    if (this.latestStepName != null) {
      json[r'latestStepName'] = this.latestStepName;
    } else {
      json[r'latestStepName'] = null;
    }
    return json;
  }

  /// Returns a new [ExecutionExternalMessageSummaryDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExecutionExternalMessageSummaryDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return ExecutionExternalMessageSummaryDto(
        count: mapValueOfType<int>(json, r'count'),
        services: json[r'services'] is Iterable
            ? (json[r'services'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        latestService: mapValueOfType<String>(json, r'latestService'),
        latestDirection: mapValueOfType<String>(json, r'latestDirection'),
        latestContent: mapValueOfType<String>(json, r'latestContent'),
        latestAt: mapValueOfType<int>(json, r'latestAt'),
        latestStepName: mapValueOfType<String>(json, r'latestStepName'),
      );
    }
    return null;
  }

  static List<ExecutionExternalMessageSummaryDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ExecutionExternalMessageSummaryDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExecutionExternalMessageSummaryDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExecutionExternalMessageSummaryDto> mapFromJson(dynamic json) {
    final map = <String, ExecutionExternalMessageSummaryDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExecutionExternalMessageSummaryDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExecutionExternalMessageSummaryDto-objects as value to a dart map
  static Map<String, List<ExecutionExternalMessageSummaryDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ExecutionExternalMessageSummaryDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExecutionExternalMessageSummaryDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

