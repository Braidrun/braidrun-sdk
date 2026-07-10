# braidrun_sdk.model.ArtifactDto

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**path** | **String** | Physical storage location (node-local; prefer `downloadUrl`). | 
**type** | **String** |  | 
**size** | **int** | Size in bytes. | 
**downloadUrl** | **String** | URL to download the artifact content. | 
**previewable** | **bool** |  | 
**storageKey** | **String** | Backend-agnostic object key when using object storage. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


