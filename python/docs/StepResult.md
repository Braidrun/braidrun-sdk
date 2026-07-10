# StepResult

Result of a single workflow step.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**step_name** | **str** |  | 
**status** | **str** |  | 
**output** | **str** |  | [optional] 
**error** | **str** |  | [optional] 
**started_at** | **int** |  | 
**completed_at** | **int** |  | [optional] 
**duration** | **int** |  | [optional] 
**agent_name** | **str** |  | [optional] 
**retries** | **int** |  | [optional] 
**events** | [**List[AgentEventDto]**](AgentEventDto.md) |  | [optional] 
**step_type** | **str** |  | [optional] [default to 'normal']
**artifacts** | [**List[ArtifactDto]**](ArtifactDto.md) |  | [optional] 
**group_chat_messages** | **List[Dict[str, object]]** | Group-chat messages emitted by the step (opaque structure). | [optional] 
**iteration_info** | **Dict[str, object]** | repeat_until iteration info (opaque structure). | [optional] 
**delegation_records** | **List[Dict[str, object]]** | agent_based delegation records (opaque structure). | [optional] 
**parent_step_name** | **str** |  | [optional] 
**sub_workflow_name** | **str** |  | [optional] 
**produced_variables** | **Dict[str, str]** | A map of string keys to string values. | [optional] 

## Example

```python
from braidrun_sdk.models.step_result import StepResult

# TODO update the JSON string below
json = "{}"
# create an instance of StepResult from a JSON string
step_result_instance = StepResult.from_json(json)
# print the JSON string representation of the object
print(StepResult.to_json())

# convert the object into a dict
step_result_dict = step_result_instance.to_dict()
# create an instance of StepResult from a dict
step_result_from_dict = StepResult.from_dict(step_result_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


