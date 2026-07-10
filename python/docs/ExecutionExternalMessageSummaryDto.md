# ExecutionExternalMessageSummaryDto

Summary of outbound third-party chat messages during a run.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**count** | **int** |  | [optional] 
**services** | **List[str]** |  | [optional] 
**latest_service** | **str** |  | [optional] 
**latest_direction** | **str** |  | [optional] 
**latest_content** | **str** |  | [optional] 
**latest_at** | **int** |  | [optional] 
**latest_step_name** | **str** |  | [optional] 

## Example

```python
from braidrun_sdk.models.execution_external_message_summary_dto import ExecutionExternalMessageSummaryDto

# TODO update the JSON string below
json = "{}"
# create an instance of ExecutionExternalMessageSummaryDto from a JSON string
execution_external_message_summary_dto_instance = ExecutionExternalMessageSummaryDto.from_json(json)
# print the JSON string representation of the object
print(ExecutionExternalMessageSummaryDto.to_json())

# convert the object into a dict
execution_external_message_summary_dto_dict = execution_external_message_summary_dto_instance.to_dict()
# create an instance of ExecutionExternalMessageSummaryDto from a dict
execution_external_message_summary_dto_from_dict = ExecutionExternalMessageSummaryDto.from_dict(execution_external_message_summary_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


