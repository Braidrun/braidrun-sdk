# WebhookStatsBreakdownItem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**key** | **str** |  | 
**label** | **str** |  | 
**count** | **int** |  | 
**percentage** | **float** |  | 

## Example

```python
from braidrun_sdk.models.webhook_stats_breakdown_item import WebhookStatsBreakdownItem

# TODO update the JSON string below
json = "{}"
# create an instance of WebhookStatsBreakdownItem from a JSON string
webhook_stats_breakdown_item_instance = WebhookStatsBreakdownItem.from_json(json)
# print the JSON string representation of the object
print(WebhookStatsBreakdownItem.to_json())

# convert the object into a dict
webhook_stats_breakdown_item_dict = webhook_stats_breakdown_item_instance.to_dict()
# create an instance of WebhookStatsBreakdownItem from a dict
webhook_stats_breakdown_item_from_dict = WebhookStatsBreakdownItem.from_dict(webhook_stats_breakdown_item_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


