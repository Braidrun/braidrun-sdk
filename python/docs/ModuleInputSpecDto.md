# ModuleInputSpecDto


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** |  | 
**type** | **str** |  | [optional] [default to 'string']
**required** | **bool** |  | [optional] 
**default** | **str** |  | [optional] 
**description** | **str** |  | [optional] 
**example** | **str** |  | [optional] 
**maps_to_variable** | **str** |  | [optional] 
**allowed_values** | **List[str]** |  | [optional] 
**min** | **float** |  | [optional] 
**max** | **float** |  | [optional] 

## Example

```python
from braidrun_sdk.models.module_input_spec_dto import ModuleInputSpecDto

# TODO update the JSON string below
json = "{}"
# create an instance of ModuleInputSpecDto from a JSON string
module_input_spec_dto_instance = ModuleInputSpecDto.from_json(json)
# print the JSON string representation of the object
print(ModuleInputSpecDto.to_json())

# convert the object into a dict
module_input_spec_dto_dict = module_input_spec_dto_instance.to_dict()
# create an instance of ModuleInputSpecDto from a dict
module_input_spec_dto_from_dict = ModuleInputSpecDto.from_dict(module_input_spec_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


