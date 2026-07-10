# PaginatedWebhooks

A page of webhooks.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[WebhookRegistration]**](WebhookRegistration.md) |  | 
**total** | **int** |  | 
**page** | **int** |  | 
**size** | **int** |  | 

## Example

```python
from braidrun_sdk.models.paginated_webhooks import PaginatedWebhooks

# TODO update the JSON string below
json = "{}"
# create an instance of PaginatedWebhooks from a JSON string
paginated_webhooks_instance = PaginatedWebhooks.from_json(json)
# print the JSON string representation of the object
print(PaginatedWebhooks.to_json())

# convert the object into a dict
paginated_webhooks_dict = paginated_webhooks_instance.to_dict()
# create an instance of PaginatedWebhooks from a dict
paginated_webhooks_from_dict = PaginatedWebhooks.from_dict(paginated_webhooks_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


