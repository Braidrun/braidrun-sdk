# UpdateWebhookRequest

Partial update. Only fields present are changed. `null` values are ignored except `clearApiKeyId`, which detaches a bound API key. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** |  | [optional] 
**description** | **str** |  | [optional] 
**secret_key** | **str** |  | [optional] 
**api_key_id** | **str** |  | [optional] 
**clear_api_key_id** | **bool** | Pass &#x60;true&#x60; to clear &#x60;apiKeyId&#x60; and switch to legacy HMAC auth. | [optional] 
**enabled** | **bool** |  | [optional] 
**allowed_source_ips** | **List[str]** |  | [optional] 
**variable_mapping** | **Dict[str, str]** |  | [optional] 

## Example

```python
from braidrun_sdk.models.update_webhook_request import UpdateWebhookRequest

# TODO update the JSON string below
json = "{}"
# create an instance of UpdateWebhookRequest from a JSON string
update_webhook_request_instance = UpdateWebhookRequest.from_json(json)
# print the JSON string representation of the object
print(UpdateWebhookRequest.to_json())

# convert the object into a dict
update_webhook_request_dict = update_webhook_request_instance.to_dict()
# create an instance of UpdateWebhookRequest from a dict
update_webhook_request_from_dict = UpdateWebhookRequest.from_dict(update_webhook_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


