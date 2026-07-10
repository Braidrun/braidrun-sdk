//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApprovalListResponse {
  /// Returns a new [ApprovalListResponse] instance.
  ApprovalListResponse({
    this.approvals = const [],
    required this.total,
    this.page,
    this.size,
  });

  List<ApprovalRecord> approvals;

  int total;

  int? page;

  int? size;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApprovalListResponse &&
    _deepEquality.equals(other.approvals, approvals) &&
    other.total == total &&
    other.page == page &&
    other.size == size;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (approvals.hashCode) +
    (total.hashCode) +
    (page == null ? 0 : page!.hashCode) +
    (size == null ? 0 : size!.hashCode);

  @override
  String toString() => 'ApprovalListResponse[approvals=$approvals, total=$total, page=$page, size=$size]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'approvals'] = this.approvals;
      json[r'total'] = this.total;
    if (this.page != null) {
      json[r'page'] = this.page;
    } else {
      json[r'page'] = null;
    }
    if (this.size != null) {
      json[r'size'] = this.size;
    } else {
      json[r'size'] = null;
    }
    return json;
  }

  /// Returns a new [ApprovalListResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApprovalListResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'approvals'), 'Required key "ApprovalListResponse[approvals]" is missing from JSON.');
        assert(json[r'approvals'] != null, 'Required key "ApprovalListResponse[approvals]" has a null value in JSON.');
        assert(json.containsKey(r'total'), 'Required key "ApprovalListResponse[total]" is missing from JSON.');
        assert(json[r'total'] != null, 'Required key "ApprovalListResponse[total]" has a null value in JSON.');
        return true;
      }());

      return ApprovalListResponse(
        approvals: ApprovalRecord.listFromJson(json[r'approvals']),
        total: mapValueOfType<int>(json, r'total')!,
        page: mapValueOfType<int>(json, r'page'),
        size: mapValueOfType<int>(json, r'size'),
      );
    }
    return null;
  }

  static List<ApprovalListResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalListResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalListResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApprovalListResponse> mapFromJson(dynamic json) {
    final map = <String, ApprovalListResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApprovalListResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApprovalListResponse-objects as value to a dart map
  static Map<String, List<ApprovalListResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApprovalListResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApprovalListResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'approvals',
    'total',
  };
}

