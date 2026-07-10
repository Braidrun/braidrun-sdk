# ModuleOutputSpecDto


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** |  | 
**type** | **str** |  | [optional] [default to 'string']
**description** | **str** |  | [optional] 
**source** | **str** |  | 

## Example

```python
from braidrun_sdk.models.module_output_spec_dto import ModuleOutputSpecDto

# TODO update the JSON string below
json = "{}"
# create an instance of ModuleOutputSpecDto from a JSON string
module_output_spec_dto_instance = ModuleOutputSpecDto.from_json(json)
# print the JSON string representation of the object
print(ModuleOutputSpecDto.to_json())

# convert the object into a dict
module_output_spec_dto_dict = module_output_spec_dto_instance.to_dict()
# create an instance of ModuleOutputSpecDto from a dict
module_output_spec_dto_from_dict = ModuleOutputSpecDto.from_dict(module_output_spec_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


