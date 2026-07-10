# WorkflowModuleContractDto

Declares a workflow as a reusable module with a typed input/output contract. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**enabled** | **bool** |  | [optional] 
**display_name** | **str** |  | [optional] 
**description** | **str** |  | [optional] 
**category** | **str** |  | [optional] 
**icon** | **str** |  | [optional] 
**tags** | **List[str]** |  | [optional] 
**inputs** | [**List[ModuleInputSpecDto]**](ModuleInputSpecDto.md) |  | [optional] 
**outputs** | [**List[ModuleOutputSpecDto]**](ModuleOutputSpecDto.md) |  | [optional] 
**contract_version** | **str** |  | [optional] 
**deprecated** | **bool** |  | [optional] 
**deprecation_note** | **str** |  | [optional] 
**examples** | [**List[ModuleUsageExampleDto]**](ModuleUsageExampleDto.md) |  | [optional] 

## Example

```python
from braidrun_sdk.models.workflow_module_contract_dto import WorkflowModuleContractDto

# TODO update the JSON string below
json = "{}"
# create an instance of WorkflowModuleContractDto from a JSON string
workflow_module_contract_dto_instance = WorkflowModuleContractDto.from_json(json)
# print the JSON string representation of the object
print(WorkflowModuleContractDto.to_json())

# convert the object into a dict
workflow_module_contract_dto_dict = workflow_module_contract_dto_instance.to_dict()
# create an instance of WorkflowModuleContractDto from a dict
workflow_module_contract_dto_from_dict = WorkflowModuleContractDto.from_dict(workflow_module_contract_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


