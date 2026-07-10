//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApprovalWebhookRequest {
  /// Returns a new [ApprovalWebhookRequest] instance.
  ApprovalWebhookRequest({
    required this.approvalId,
    required this.decision,
    this.comment,
  });

  String approvalId;

  ApprovalWebhookRequestDecisionEnum decision;

  String? comment;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApprovalWebhookRequest &&
    other.approvalId == approvalId &&
    other.decision == decision &&
    other.comment == comment;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (approvalId.hashCode) +
    (decision.hashCode) +
    (comment == null ? 0 : comment!.hashCode);

  @override
  String toString() => 'ApprovalWebhookRequest[approvalId=$approvalId, decision=$decision, comment=$comment]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'approvalId'] = this.approvalId;
      json[r'decision'] = this.decision;
    if (this.comment != null) {
      json[r'comment'] = this.comment;
    } else {
      json[r'comment'] = null;
    }
    return json;
  }

  /// Returns a new [ApprovalWebhookRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApprovalWebhookRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'approvalId'), 'Required key "ApprovalWebhookRequest[approvalId]" is missing from JSON.');
        assert(json[r'approvalId'] != null, 'Required key "ApprovalWebhookRequest[approvalId]" has a null value in JSON.');
        assert(json.containsKey(r'decision'), 'Required key "ApprovalWebhookRequest[decision]" is missing from JSON.');
        assert(json[r'decision'] != null, 'Required key "ApprovalWebhookRequest[decision]" has a null value in JSON.');
        return true;
      }());

      return ApprovalWebhookRequest(
        approvalId: mapValueOfType<String>(json, r'approvalId')!,
        decision: ApprovalWebhookRequestDecisionEnum.fromJson(json[r'decision'])!,
        comment: mapValueOfType<String>(json, r'comment'),
      );
    }
    return null;
  }

  static List<ApprovalWebhookRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalWebhookRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalWebhookRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApprovalWebhookRequest> mapFromJson(dynamic json) {
    final map = <String, ApprovalWebhookRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApprovalWebhookRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApprovalWebhookRequest-objects as value to a dart map
  static Map<String, List<ApprovalWebhookRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApprovalWebhookRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApprovalWebhookRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'approvalId',
    'decision',
  };
}


class ApprovalWebhookRequestDecisionEnum {
  /// Instantiate a new enum with the provided [value].
  const ApprovalWebhookRequestDecisionEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const approve = ApprovalWebhookRequestDecisionEnum._(r'approve');
  static const reject = ApprovalWebhookRequestDecisionEnum._(r'reject');

  /// List of all possible values in this [enum][ApprovalWebhookRequestDecisionEnum].
  static const values = <ApprovalWebhookRequestDecisionEnum>[
    approve,
    reject,
  ];

  static ApprovalWebhookRequestDecisionEnum? fromJson(dynamic value) => ApprovalWebhookRequestDecisionEnumTypeTransformer().decode(value);

  static List<ApprovalWebhookRequestDecisionEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalWebhookRequestDecisionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalWebhookRequestDecisionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ApprovalWebhookRequestDecisionEnum] to String,
/// and [decode] dynamic data back to [ApprovalWebhookRequestDecisionEnum].
class ApprovalWebhookRequestDecisionEnumTypeTransformer {
  factory ApprovalWebhookRequestDecisionEnumTypeTransformer() => _instance ??= const ApprovalWebhookRequestDecisionEnumTypeTransformer._();

  const ApprovalWebhookRequestDecisionEnumTypeTransformer._();

  String encode(ApprovalWebhookRequestDecisionEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ApprovalWebhookRequestDecisionEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ApprovalWebhookRequestDecisionEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'approve': return ApprovalWebhookRequestDecisionEnum.approve;
        case r'reject': return ApprovalWebhookRequestDecisionEnum.reject;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ApprovalWebhookRequestDecisionEnumTypeTransformer] instance.
  static ApprovalWebhookRequestDecisionEnumTypeTransformer? _instance;
}


