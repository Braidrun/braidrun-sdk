# ArtifactDto

Metadata for a single artifact produced by an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**path** | **string** | Physical storage location (node-local; prefer &#x60;downloadUrl&#x60;). | [default to undefined]
**type** | **string** |  | [default to undefined]
**size** | **number** | Size in bytes. | [default to undefined]
**downloadUrl** | **string** | URL to download the artifact content. | [default to undefined]
**previewable** | **boolean** |  | [default to undefined]
**storageKey** | **string** | Backend-agnostic object key when using object storage. | [optional] [default to undefined]

## Example

```typescript
import { ArtifactDto } from 'braidrun-sdk-axios';

const instance: ArtifactDto = {
    id,
    name,
    path,
    type,
    size,
    downloadUrl,
    previewable,
    storageKey,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
