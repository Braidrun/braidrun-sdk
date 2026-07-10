

# ArtifactDto

Metadata for a single artifact produced by an execution.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**name** | **String** |  |  |
|**path** | **String** | Physical storage location (node-local; prefer &#x60;downloadUrl&#x60;). |  |
|**type** | **String** |  |  |
|**size** | **Long** | Size in bytes. |  |
|**downloadUrl** | **String** | URL to download the artifact content. |  |
|**previewable** | **Boolean** |  |  |
|**storageKey** | **String** | Backend-agnostic object key when using object storage. |  [optional] |



