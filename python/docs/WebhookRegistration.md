# WebhookRegistration

A webhook binding an inbound trigger URL to a workflow.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** |  | 
**workflow_id** | **str** |  | 
**owner_id** | **str** |  | 
**name** | **str** |  | 
**description** | **str** |  | [optional] 
**secret_key** | **str** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional] 
**api_key_id** | **str** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  | [optional] 
**enabled** | **bool** |  | 
**allowed_source_ips** | **List[str]** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional] 
**variable_mapping** | **Dict[str, str]** | Maps payload fields to workflow input variables. | [optional] 
**created_at** | **int** |  | [optional] 
**updated_at** | **int** |  | [optional] 
**last_triggered_at** | **int** |  | [optional] 
**trigger_count** | **int** |  | [optional] 

## Example

```python
from braidrun_sdk.models.webhook_registration import WebhookRegistration

# TODO update the JSON string below
json = "{}"
# create an instance of WebhookRegistration from a JSON string
webhook_registration_instance = WebhookRegistration.from_json(json)
# print the JSON string representation of the object
print(WebhookRegistration.to_json())

# convert the object into a dict
webhook_registration_dict = webhook_registration_instance.to_dict()
# create an instance of WebhookRegistration from a dict
webhook_registration_from_dict = WebhookRegistration.from_dict(webhook_registration_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


