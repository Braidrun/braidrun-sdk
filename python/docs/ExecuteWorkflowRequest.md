# ExecuteWorkflowRequest

Body for starting a workflow execution via the Open Platform API.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**inputs** | **Dict[str, str]** | Input variables for the run, keyed by the workflow&#39;s variable names.  | [optional] 
**enable_monitoring** | **bool** | Whether to record detailed monitoring events for the run. | [optional] [default to True]

## Example

```python
from braidrun_sdk.models.execute_workflow_request import ExecuteWorkflowRequest

# TODO update the JSON string below
json = "{}"
# create an instance of ExecuteWorkflowRequest from a JSON string
execute_workflow_request_instance = ExecuteWorkflowRequest.from_json(json)
# print the JSON string representation of the object
print(ExecuteWorkflowRequest.to_json())

# convert the object into a dict
execute_workflow_request_dict = execute_workflow_request_instance.to_dict()
# create an instance of ExecuteWorkflowRequest from a dict
execute_workflow_request_from_dict = ExecuteWorkflowRequest.from_dict(execute_workflow_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


