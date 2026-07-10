# PaginatedExecutions

A page of executions.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[ExecutionStatus]**](ExecutionStatus.md) |  | 
**total** | **int** |  | 
**page** | **int** |  | 
**size** | **int** |  | 

## Example

```python
from braidrun_sdk.models.paginated_executions import PaginatedExecutions

# TODO update the JSON string below
json = "{}"
# create an instance of PaginatedExecutions from a JSON string
paginated_executions_instance = PaginatedExecutions.from_json(json)
# print the JSON string representation of the object
print(PaginatedExecutions.to_json())

# convert the object into a dict
paginated_executions_dict = paginated_executions_instance.to_dict()
# create an instance of PaginatedExecutions from a dict
paginated_executions_from_dict = PaginatedExecutions.from_dict(paginated_executions_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


