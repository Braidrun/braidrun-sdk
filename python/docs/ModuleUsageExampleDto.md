# ModuleUsageExampleDto


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**title** | **str** |  | 
**inputs** | **Dict[str, str]** | A map of string keys to string values. | [optional] 
**description** | **str** |  | [optional] 

## Example

```python
from braidrun_sdk.models.module_usage_example_dto import ModuleUsageExampleDto

# TODO update the JSON string below
json = "{}"
# create an instance of ModuleUsageExampleDto from a JSON string
module_usage_example_dto_instance = ModuleUsageExampleDto.from_json(json)
# print the JSON string representation of the object
print(ModuleUsageExampleDto.to_json())

# convert the object into a dict
module_usage_example_dto_dict = module_usage_example_dto_instance.to_dict()
# create an instance of ModuleUsageExampleDto from a dict
module_usage_example_dto_from_dict = ModuleUsageExampleDto.from_dict(module_usage_example_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


