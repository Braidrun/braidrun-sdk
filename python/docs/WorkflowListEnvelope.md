# WorkflowListEnvelope

Un-paginated workflow list (returned when no page/size is sent).

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflows** | [**List[WorkflowDto]**](WorkflowDto.md) |  | 
**total** | **int** |  | 

## Example

```python
from braidrun_sdk.models.workflow_list_envelope import WorkflowListEnvelope

# TODO update the JSON string below
json = "{}"
# create an instance of WorkflowListEnvelope from a JSON string
workflow_list_envelope_instance = WorkflowListEnvelope.from_json(json)
# print the JSON string representation of the object
print(WorkflowListEnvelope.to_json())

# convert the object into a dict
workflow_list_envelope_dict = workflow_list_envelope_instance.to_dict()
# create an instance of WorkflowListEnvelope from a dict
workflow_list_envelope_from_dict = WorkflowListEnvelope.from_dict(workflow_list_envelope_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


