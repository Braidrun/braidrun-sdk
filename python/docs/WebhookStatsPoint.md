# WebhookStatsPoint


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**bucket_start** | **int** |  | 
**bucket_end** | **int** |  | 
**total** | **int** |  | 
**succeeded** | **int** |  | 
**failed** | **int** |  | 

## Example

```python
from braidrun_sdk.models.webhook_stats_point import WebhookStatsPoint

# TODO update the JSON string below
json = "{}"
# create an instance of WebhookStatsPoint from a JSON string
webhook_stats_point_instance = WebhookStatsPoint.from_json(json)
# print the JSON string representation of the object
print(WebhookStatsPoint.to_json())

# convert the object into a dict
webhook_stats_point_dict = webhook_stats_point_instance.to_dict()
# create an instance of WebhookStatsPoint from a dict
webhook_stats_point_from_dict = WebhookStatsPoint.from_dict(webhook_stats_point_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


