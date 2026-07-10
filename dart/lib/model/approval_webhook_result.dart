//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApprovalWebhookResult {
  /// Returns a new [ApprovalWebhookResult] instance.
  ApprovalWebhookResult({
    required this.ok,
    this.approvalId,
    this.decision,
    this.error,
  });

  bool ok;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? approvalId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? decision;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? error;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApprovalWebhookResult &&
    other.ok == ok &&
    other.approvalId == approvalId &&
    other.decision == decision &&
    other.error == error;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (approvalId == null ? 0 : approvalId!.hashCode) +
    (decision == null ? 0 : decision!.hashCode) +
    (error == null ? 0 : error!.hashCode);

  @override
  String toString() => 'ApprovalWebhookResult[ok=$ok, approvalId=$approvalId, decision=$decision, error=$error]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
    if (this.approvalId != null) {
      json[r'approvalId'] = this.approvalId;
    } else {
      json[r'approvalId'] = null;
    }
    if (this.decision != null) {
      json[r'decision'] = this.decision;
    } else {
      json[r'decision'] = null;
    }
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    return json;
  }

  /// Returns a new [ApprovalWebhookResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApprovalWebhookResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'ok'), 'Required key "ApprovalWebhookResult[ok]" is missing from JSON.');
        assert(json[r'ok'] != null, 'Required key "ApprovalWebhookResult[ok]" has a null value in JSON.');
        return true;
      }());

      return ApprovalWebhookResult(
        ok: mapValueOfType<bool>(json, r'ok')!,
        approvalId: mapValueOfType<String>(json, r'approvalId'),
        decision: mapValueOfType<String>(json, r'decision'),
        error: mapValueOfType<String>(json, r'error'),
      );
    }
    return null;
  }

  static List<ApprovalWebhookResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalWebhookResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalWebhookResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApprovalWebhookResult> mapFromJson(dynamic json) {
    final map = <String, ApprovalWebhookResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApprovalWebhookResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApprovalWebhookResult-objects as value to a dart map
  static Map<String, List<ApprovalWebhookResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApprovalWebhookResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApprovalWebhookResult.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
  };
}

