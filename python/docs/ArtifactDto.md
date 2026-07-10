# ArtifactDto

Metadata for a single artifact produced by an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** |  | 
**name** | **str** |  | 
**path** | **str** | Physical storage location (node-local; prefer &#x60;downloadUrl&#x60;). | 
**type** | **str** |  | 
**size** | **int** | Size in bytes. | 
**download_url** | **str** | URL to download the artifact content. | 
**previewable** | **bool** |  | 
**storage_key** | **str** | Backend-agnostic object key when using object storage. | [optional] 

## Example

```python
from braidrun_sdk.models.artifact_dto import ArtifactDto

# TODO update the JSON string below
json = "{}"
# create an instance of ArtifactDto from a JSON string
artifact_dto_instance = ArtifactDto.from_json(json)
# print the JSON string representation of the object
print(ArtifactDto.to_json())

# convert the object into a dict
artifact_dto_dict = artifact_dto_instance.to_dict()
# create an instance of ArtifactDto from a dict
artifact_dto_from_dict = ArtifactDto.from_dict(artifact_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


