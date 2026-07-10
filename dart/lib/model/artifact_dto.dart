//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ArtifactDto {
  /// Returns a new [ArtifactDto] instance.
  ArtifactDto({
    required this.id,
    required this.name,
    required this.path,
    required this.type,
    required this.size,
    required this.downloadUrl,
    required this.previewable,
    this.storageKey,
  });

  String id;

  String name;

  /// Physical storage location (node-local; prefer `downloadUrl`).
  String path;

  String type;

  /// Size in bytes.
  int size;

  /// URL to download the artifact content.
  String downloadUrl;

  bool previewable;

  /// Backend-agnostic object key when using object storage.
  String? storageKey;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ArtifactDto &&
    other.id == id &&
    other.name == name &&
    other.path == path &&
    other.type == type &&
    other.size == size &&
    other.downloadUrl == downloadUrl &&
    other.previewable == previewable &&
    other.storageKey == storageKey;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (name.hashCode) +
    (path.hashCode) +
    (type.hashCode) +
    (size.hashCode) +
    (downloadUrl.hashCode) +
    (previewable.hashCode) +
    (storageKey == null ? 0 : storageKey!.hashCode);

  @override
  String toString() => 'ArtifactDto[id=$id, name=$name, path=$path, type=$type, size=$size, downloadUrl=$downloadUrl, previewable=$previewable, storageKey=$storageKey]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'path'] = this.path;
      json[r'type'] = this.type;
      json[r'size'] = this.size;
      json[r'downloadUrl'] = this.downloadUrl;
      json[r'previewable'] = this.previewable;
    if (this.storageKey != null) {
      json[r'storageKey'] = this.storageKey;
    } else {
      json[r'storageKey'] = null;
    }
    return json;
  }

  /// Returns a new [ArtifactDto] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ArtifactDto? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "ArtifactDto[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ArtifactDto[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "ArtifactDto[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ArtifactDto[name]" has a null value in JSON.');
        assert(json.containsKey(r'path'), 'Required key "ArtifactDto[path]" is missing from JSON.');
        assert(json[r'path'] != null, 'Required key "ArtifactDto[path]" has a null value in JSON.');
        assert(json.containsKey(r'type'), 'Required key "ArtifactDto[type]" is missing from JSON.');
        assert(json[r'type'] != null, 'Required key "ArtifactDto[type]" has a null value in JSON.');
        assert(json.containsKey(r'size'), 'Required key "ArtifactDto[size]" is missing from JSON.');
        assert(json[r'size'] != null, 'Required key "ArtifactDto[size]" has a null value in JSON.');
        assert(json.containsKey(r'downloadUrl'), 'Required key "ArtifactDto[downloadUrl]" is missing from JSON.');
        assert(json[r'downloadUrl'] != null, 'Required key "ArtifactDto[downloadUrl]" has a null value in JSON.');
        assert(json.containsKey(r'previewable'), 'Required key "ArtifactDto[previewable]" is missing from JSON.');
        assert(json[r'previewable'] != null, 'Required key "ArtifactDto[previewable]" has a null value in JSON.');
        return true;
      }());

      return ArtifactDto(
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        path: mapValueOfType<String>(json, r'path')!,
        type: mapValueOfType<String>(json, r'type')!,
        size: mapValueOfType<int>(json, r'size')!,
        downloadUrl: mapValueOfType<String>(json, r'downloadUrl')!,
        previewable: mapValueOfType<bool>(json, r'previewable')!,
        storageKey: mapValueOfType<String>(json, r'storageKey'),
      );
    }
    return null;
  }

  static List<ArtifactDto> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ArtifactDto>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ArtifactDto.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ArtifactDto> mapFromJson(dynamic json) {
    final map = <String, ArtifactDto>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ArtifactDto.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ArtifactDto-objects as value to a dart map
  static Map<String, List<ArtifactDto>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ArtifactDto>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ArtifactDto.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
    'path',
    'type',
    'size',
    'downloadUrl',
    'previewable',
  };
}

