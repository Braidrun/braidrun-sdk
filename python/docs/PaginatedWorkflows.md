# PaginatedWorkflows

A page of workflows.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[WorkflowDto]**](WorkflowDto.md) |  | 
**total** | **int** |  | 
**page** | **int** |  | 
**size** | **int** |  | 

## Example

```python
from braidrun_sdk.models.paginated_workflows import PaginatedWorkflows

# TODO update the JSON string below
json = "{}"
# create an instance of PaginatedWorkflows from a JSON string
paginated_workflows_instance = PaginatedWorkflows.from_json(json)
# print the JSON string representation of the object
print(PaginatedWorkflows.to_json())

# convert the object into a dict
paginated_workflows_dict = paginated_workflows_instance.to_dict()
# create an instance of PaginatedWorkflows from a dict
paginated_workflows_from_dict = PaginatedWorkflows.from_dict(paginated_workflows_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


