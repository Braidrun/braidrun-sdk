//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ListWorkflows200Response {
  /// Returns a new [ListWorkflows200Response] instance.
  ListWorkflows200Response({
    this.workflows = const [],
    required this.total,
    this.items = const [],
    required this.page,
    required this.size,
  });

  List<WorkflowDto> workflows;

  int total;

  List<WorkflowDto> items;

  int page;

  int size;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ListWorkflows200Response &&
    _deepEquality.equals(other.workflows, workflows) &&
    other.total == total &&
    _deepEquality.equals(other.items, items) &&
    other.page == page &&
    other.size == size;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workflows.hashCode) +
    (total.hashCode) +
    (items.hashCode) +
    (page.hashCode) +
    (size.hashCode);

  @override
  String toString() => 'ListWorkflows200Response[workflows=$workflows, total=$total, items=$items, page=$page, size=$size]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'workflows'] = this.workflows;
      json[r'total'] = this.total;
      json[r'items'] = this.items;
      json[r'page'] = this.page;
      json[r'size'] = this.size;
    return json;
  }

  /// Returns a new [ListWorkflows200Response] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ListWorkflows200Response? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'workflows'), 'Required key "ListWorkflows200Response[workflows]" is missing from JSON.');
        assert(json[r'workflows'] != null, 'Required key "ListWorkflows200Response[workflows]" has a null value in JSON.');
        assert(json.containsKey(r'total'), 'Required key "ListWorkflows200Response[total]" is missing from JSON.');
        assert(json[r'total'] != null, 'Required key "ListWorkflows200Response[total]" has a null value in JSON.');
        assert(json.containsKey(r'items'), 'Required key "ListWorkflows200Response[items]" is missing from JSON.');
        assert(json[r'items'] != null, 'Required key "ListWorkflows200Response[items]" has a null value in JSON.');
        assert(json.containsKey(r'page'), 'Required key "ListWorkflows200Response[page]" is missing from JSON.');
        assert(json[r'page'] != null, 'Required key "ListWorkflows200Response[page]" has a null value in JSON.');
        assert(json.containsKey(r'size'), 'Required key "ListWorkflows200Response[size]" is missing from JSON.');
        assert(json[r'size'] != null, 'Required key "ListWorkflows200Response[size]" has a null value in JSON.');
        return true;
      }());

      return ListWorkflows200Response(
        workflows: WorkflowDto.listFromJson(json[r'workflows']),
        total: mapValueOfType<int>(json, r'total')!,
        items: WorkflowDto.listFromJson(json[r'items']),
        page: mapValueOfType<int>(json, r'page')!,
        size: mapValueOfType<int>(json, r'size')!,
      );
    }
    return null;
  }

  static List<ListWorkflows200Response> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ListWorkflows200Response>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ListWorkflows200Response.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ListWorkflows200Response> mapFromJson(dynamic json) {
    final map = <String, ListWorkflows200Response>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ListWorkflows200Response.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ListWorkflows200Response-objects as value to a dart map
  static Map<String, List<ListWorkflows200Response>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ListWorkflows200Response>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ListWorkflows200Response.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'workflows',
    'total',
    'items',
    'page',
    'size',
  };
}

