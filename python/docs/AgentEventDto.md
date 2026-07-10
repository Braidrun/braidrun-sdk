# AgentEventDto

A single monitoring event emitted during a step.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**timestamp** | **int** |  | 
**type** | **str** |  | 
**category** | **str** |  | 
**sub_category** | **str** |  | [optional] 
**summary** | **str** |  | 
**detail** | **str** |  | [optional] 
**input_tokens** | **int** |  | [optional] 
**output_tokens** | **int** |  | [optional] 
**total_tokens** | **int** |  | [optional] 

## Example

```python
from braidrun_sdk.models.agent_event_dto import AgentEventDto

# TODO update the JSON string below
json = "{}"
# create an instance of AgentEventDto from a JSON string
agent_event_dto_instance = AgentEventDto.from_json(json)
# print the JSON string representation of the object
print(AgentEventDto.to_json())

# convert the object into a dict
agent_event_dto_dict = agent_event_dto_instance.to_dict()
# create an instance of AgentEventDto from a dict
agent_event_dto_from_dict = AgentEventDto.from_dict(agent_event_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


