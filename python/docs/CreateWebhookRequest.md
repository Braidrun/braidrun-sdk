# CreateWebhookRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflow_id** | **str** |  | 
**name** | **str** |  | 
**description** | **str** |  | [optional] 
**secret_key** | **str** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. | [optional] 
**api_key_id** | **str** | Bind the webhook to this API key (preferred). | [optional] 
**enabled** | **bool** |  | [optional] 
**allowed_source_ips** | **List[str]** |  | [optional] 
**variable_mapping** | **Dict[str, str]** | A map of string keys to string values. | [optional] 

## Example

```python
from braidrun_sdk.models.create_webhook_request import CreateWebhookRequest

# TODO update the JSON string below
json = "{}"
# create an instance of CreateWebhookRequest from a JSON string
create_webhook_request_instance = CreateWebhookRequest.from_json(json)
# print the JSON string representation of the object
print(CreateWebhookRequest.to_json())

# convert the object into a dict
create_webhook_request_dict = create_webhook_request_instance.to_dict()
# create an instance of CreateWebhookRequest from a dict
create_webhook_request_from_dict = CreateWebhookRequest.from_dict(create_webhook_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


