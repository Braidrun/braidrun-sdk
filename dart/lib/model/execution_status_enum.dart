//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// Lifecycle state of an execution.
class ExecutionStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const ExecutionStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const PENDING = ExecutionStatusEnum._(r'PENDING');
  static const RUNNING = ExecutionStatusEnum._(r'RUNNING');
  static const COMPLETED = ExecutionStatusEnum._(r'COMPLETED');
  static const FAILED = ExecutionStatusEnum._(r'FAILED');
  static const CANCELLED = ExecutionStatusEnum._(r'CANCELLED');
  static const INTERRUPTED = ExecutionStatusEnum._(r'INTERRUPTED');

  /// List of all possible values in this [enum][ExecutionStatusEnum].
  static const values = <ExecutionStatusEnum>[
    PENDING,
    RUNNING,
    COMPLETED,
    FAILED,
    CANCELLED,
    INTERRUPTED,
  ];

  static ExecutionStatusEnum? fromJson(dynamic value) => ExecutionStatusEnumTypeTransformer().decode(value);

  static List<ExecutionStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ExecutionStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExecutionStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ExecutionStatusEnum] to String,
/// and [decode] dynamic data back to [ExecutionStatusEnum].
class ExecutionStatusEnumTypeTransformer {
  factory ExecutionStatusEnumTypeTransformer() => _instance ??= const ExecutionStatusEnumTypeTransformer._();

  const ExecutionStatusEnumTypeTransformer._();

  String encode(ExecutionStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ExecutionStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ExecutionStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'PENDING': return ExecutionStatusEnum.PENDING;
        case r'RUNNING': return ExecutionStatusEnum.RUNNING;
        case r'COMPLETED': return ExecutionStatusEnum.COMPLETED;
        case r'FAILED': return ExecutionStatusEnum.FAILED;
        case r'CANCELLED': return ExecutionStatusEnum.CANCELLED;
        case r'INTERRUPTED': return ExecutionStatusEnum.INTERRUPTED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ExecutionStatusEnumTypeTransformer] instance.
  static ExecutionStatusEnumTypeTransformer? _instance;
}

