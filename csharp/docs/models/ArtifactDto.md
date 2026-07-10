# Braidrun.Sdk.Model.ArtifactDto
Metadata for a single artifact produced by an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Name** | **string** |  | 
**Path** | **string** | Physical storage location (node-local; prefer &#x60;downloadUrl&#x60;). | 
**Type** | **string** |  | 
**Size** | **long** | Size in bytes. | 
**DownloadUrl** | **string** | URL to download the artifact content. | 
**Previewable** | **bool** |  | 
**StorageKey** | **string** | Backend-agnostic object key when using object storage. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

