//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// Lifecycle state of an approval.
class ApprovalStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const ApprovalStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const PENDING = ApprovalStatusEnum._(r'PENDING');
  static const APPROVED = ApprovalStatusEnum._(r'APPROVED');
  static const REJECTED = ApprovalStatusEnum._(r'REJECTED');
  static const EXPIRED = ApprovalStatusEnum._(r'EXPIRED');

  /// List of all possible values in this [enum][ApprovalStatusEnum].
  static const values = <ApprovalStatusEnum>[
    PENDING,
    APPROVED,
    REJECTED,
    EXPIRED,
  ];

  static ApprovalStatusEnum? fromJson(dynamic value) => ApprovalStatusEnumTypeTransformer().decode(value);

  static List<ApprovalStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApprovalStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApprovalStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ApprovalStatusEnum] to String,
/// and [decode] dynamic data back to [ApprovalStatusEnum].
class ApprovalStatusEnumTypeTransformer {
  factory ApprovalStatusEnumTypeTransformer() => _instance ??= const ApprovalStatusEnumTypeTransformer._();

  const ApprovalStatusEnumTypeTransformer._();

  String encode(ApprovalStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ApprovalStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ApprovalStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'PENDING': return ApprovalStatusEnum.PENDING;
        case r'APPROVED': return ApprovalStatusEnum.APPROVED;
        case r'REJECTED': return ApprovalStatusEnum.REJECTED;
        case r'EXPIRED': return ApprovalStatusEnum.EXPIRED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ApprovalStatusEnumTypeTransformer] instance.
  static ApprovalStatusEnumTypeTransformer? _instance;
}

