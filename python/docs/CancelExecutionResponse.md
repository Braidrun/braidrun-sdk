# CancelExecutionResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**execution_id** | **str** |  | 

## Example

```python
from braidrun_sdk.models.cancel_execution_response import CancelExecutionResponse

# TODO update the JSON string below
json = "{}"
# create an instance of CancelExecutionResponse from a JSON string
cancel_execution_response_instance = CancelExecutionResponse.from_json(json)
# print the JSON string representation of the object
print(CancelExecutionResponse.to_json())

# convert the object into a dict
cancel_execution_response_dict = cancel_execution_response_instance.to_dict()
# create an instance of CancelExecutionResponse from a dict
cancel_execution_response_from_dict = CancelExecutionResponse.from_dict(cancel_execution_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


