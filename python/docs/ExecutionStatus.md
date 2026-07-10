# ExecutionStatus

Current status of an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**execution_id** | **str** |  | 
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflow_id** | **str** |  | 
**current_step** | **str** |  | [optional] 
**completed_steps** | **int** |  | [optional] 
**total_steps** | **int** |  | [optional] 
**progress** | **float** | Fraction complete, 0.0–1.0. | [optional] 
**started_at** | **int** |  | 
**completed_at** | **int** |  | [optional] 
**error** | **str** |  | [optional] 
**step_results** | [**Dict[str, StepResult]**](StepResult.md) | Per-step results keyed by step name. | [optional] 
**recovered_failure_steps** | **List[str]** |  | [optional] 
**debug_state** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**auto_resume_attempt_count** | **int** |  | [optional] 
**executing_on_node** | **str** |  | [optional] 
**last_heartbeat_at** | **int** |  | [optional] 
**owner_id** | **str** |  | [optional] 
**external_messages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] 

## Example

```python
from braidrun_sdk.models.execution_status import ExecutionStatus

# TODO update the JSON string below
json = "{}"
# create an instance of ExecutionStatus from a JSON string
execution_status_instance = ExecutionStatus.from_json(json)
# print the JSON string representation of the object
print(ExecutionStatus.to_json())

# convert the object into a dict
execution_status_dict = execution_status_instance.to_dict()
# create an instance of ExecutionStatus from a dict
execution_status_from_dict = ExecutionStatus.from_dict(execution_status_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


