# WorkflowPermissionsDto

Per-request permission matrix for the current caller.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**can_view** | **bool** |  | [optional] 
**can_execute** | **bool** |  | [optional] 
**can_edit** | **bool** |  | [optional] 
**can_share** | **bool** |  | [optional] 
**can_delete** | **bool** |  | [optional] 

## Example

```python
from braidrun_sdk.models.workflow_permissions_dto import WorkflowPermissionsDto

# TODO update the JSON string below
json = "{}"
# create an instance of WorkflowPermissionsDto from a JSON string
workflow_permissions_dto_instance = WorkflowPermissionsDto.from_json(json)
# print the JSON string representation of the object
print(WorkflowPermissionsDto.to_json())

# convert the object into a dict
workflow_permissions_dto_dict = workflow_permissions_dto_instance.to_dict()
# create an instance of WorkflowPermissionsDto from a dict
workflow_permissions_dto_from_dict = WorkflowPermissionsDto.from_dict(workflow_permissions_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


