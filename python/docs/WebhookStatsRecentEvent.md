# WebhookStatsRecentEvent


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** |  | 
**created_at** | **int** |  | 
**outcome** | **str** |  | 
**status_code** | **int** |  | [optional] 
**message** | **str** |  | [optional] 
**failure_reason** | **str** |  | [optional] 
**execution_id** | **str** |  | [optional] 
**duration_ms** | **int** |  | [optional] 
**payload_bytes** | **int** |  | [optional] 
**client_ip** | **str** |  | [optional] 
**user_agent** | **str** |  | [optional] 
**request_id** | **str** |  | [optional] 
**event_type** | **str** |  | [optional] 
**auth_mode** | **str** |  | [optional] 

## Example

```python
from braidrun_sdk.models.webhook_stats_recent_event import WebhookStatsRecentEvent

# TODO update the JSON string below
json = "{}"
# create an instance of WebhookStatsRecentEvent from a JSON string
webhook_stats_recent_event_instance = WebhookStatsRecentEvent.from_json(json)
# print the JSON string representation of the object
print(WebhookStatsRecentEvent.to_json())

# convert the object into a dict
webhook_stats_recent_event_dict = webhook_stats_recent_event_instance.to_dict()
# create an instance of WebhookStatsRecentEvent from a dict
webhook_stats_recent_event_from_dict = WebhookStatsRecentEvent.from_dict(webhook_stats_recent_event_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


