# BraidrunSdk::ArtifactDto

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **path** | **String** | Physical storage location (node-local; prefer &#x60;downloadUrl&#x60;). |  |
| **type** | **String** |  |  |
| **size** | **Integer** | Size in bytes. |  |
| **download_url** | **String** | URL to download the artifact content. |  |
| **previewable** | **Boolean** |  |  |
| **storage_key** | **String** | Backend-agnostic object key when using object storage. | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ArtifactDto.new(
  id: null,
  name: null,
  path: null,
  type: null,
  size: null,
  download_url: null,
  previewable: null,
  storage_key: null
)
```

