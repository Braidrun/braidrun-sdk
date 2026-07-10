# ArtifactListEnvelope


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**artifacts** | [**List[ArtifactDto]**](ArtifactDto.md) |  | 
**total** | **int** |  | 

## Example

```python
from braidrun_sdk.models.artifact_list_envelope import ArtifactListEnvelope

# TODO update the JSON string below
json = "{}"
# create an instance of ArtifactListEnvelope from a JSON string
artifact_list_envelope_instance = ArtifactListEnvelope.from_json(json)
# print the JSON string representation of the object
print(ArtifactListEnvelope.to_json())

# convert the object into a dict
artifact_list_envelope_dict = artifact_list_envelope_instance.to_dict()
# create an instance of ArtifactListEnvelope from a dict
artifact_list_envelope_from_dict = ArtifactListEnvelope.from_dict(artifact_list_envelope_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


