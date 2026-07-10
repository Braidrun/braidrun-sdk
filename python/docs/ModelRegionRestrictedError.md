# ModelRegionRestrictedError

Returned when a workflow uses a model that is not permitted in the caller's region. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**error** | **str** |  | 
**code** | **str** |  | 
**country_code** | **str** | The ISO country code that triggered the restriction. | [optional] 
**policy** | **str** | The policy that disallows the model. | [optional] 
**source_url** | **str** | Reference URL for the policy. | [optional] 

## Example

```python
from braidrun_sdk.models.model_region_restricted_error import ModelRegionRestrictedError

# TODO update the JSON string below
json = "{}"
# create an instance of ModelRegionRestrictedError from a JSON string
model_region_restricted_error_instance = ModelRegionRestrictedError.from_json(json)
# print the JSON string representation of the object
print(ModelRegionRestrictedError.to_json())

# convert the object into a dict
model_region_restricted_error_dict = model_region_restricted_error_instance.to_dict()
# create an instance of ModelRegionRestrictedError from a dict
model_region_restricted_error_from_dict = ModelRegionRestrictedError.from_dict(model_region_restricted_error_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


