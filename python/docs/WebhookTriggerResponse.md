# WebhookTriggerResponse

Returned when a webhook successfully starts an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**execution_id** | **str** |  | 
**webhook_id** | **str** |  | 
**workflow_id** | **str** |  | 
**status** | **str** |  | 
**started_at** | **int** |  | 

## Example

```python
from braidrun_sdk.models.webhook_trigger_response import WebhookTriggerResponse

# TODO update the JSON string below
json = "{}"
# create an instance of WebhookTriggerResponse from a JSON string
webhook_trigger_response_instance = WebhookTriggerResponse.from_json(json)
# print the JSON string representation of the object
print(WebhookTriggerResponse.to_json())

# convert the object into a dict
webhook_trigger_response_dict = webhook_trigger_response_instance.to_dict()
# create an instance of WebhookTriggerResponse from a dict
webhook_trigger_response_from_dict = WebhookTriggerResponse.from_dict(webhook_trigger_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


