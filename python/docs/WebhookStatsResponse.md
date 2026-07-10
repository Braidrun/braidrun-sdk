# WebhookStatsResponse

Time-bucketed delivery statistics for a webhook.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**range** | **str** | The reported window key (e.g. &#x60;7d&#x60;). | 
**granularity** | **str** | The bucket size (e.g. &#x60;day&#x60;). | 
**var_from** | **int** |  | 
**to** | **int** |  | 
**total** | **int** |  | 
**succeeded** | **int** |  | 
**failed** | **int** |  | 
**success_rate** | **float** |  | 
**failure_rate** | **float** |  | 
**lifetime_total** | **int** |  | 
**last_triggered_at** | **int** |  | [optional] 
**avg_duration_ms** | **float** |  | [optional] 
**p95_duration_ms** | **int** |  | [optional] 
**avg_payload_bytes** | **float** |  | [optional] 
**peak_bucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] 
**points** | [**List[WebhookStatsPoint]**](WebhookStatsPoint.md) |  | 
**failures_by_reason** | [**List[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**status_codes** | [**List[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**auth_modes** | [**List[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**top_client_ips** | [**List[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**top_user_agents** | [**List[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**recent_events** | [**List[WebhookStatsRecentEvent]**](WebhookStatsRecentEvent.md) |  | [optional] 

## Example

```python
from braidrun_sdk.models.webhook_stats_response import WebhookStatsResponse

# TODO update the JSON string below
json = "{}"
# create an instance of WebhookStatsResponse from a JSON string
webhook_stats_response_instance = WebhookStatsResponse.from_json(json)
# print the JSON string representation of the object
print(WebhookStatsResponse.to_json())

# convert the object into a dict
webhook_stats_response_dict = webhook_stats_response_instance.to_dict()
# create an instance of WebhookStatsResponse from a dict
webhook_stats_response_from_dict = WebhookStatsResponse.from_dict(webhook_stats_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


