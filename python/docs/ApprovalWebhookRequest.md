# ApprovalWebhookRequest

Body for recording an approval decision via webhook.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**approval_id** | **str** |  | 
**decision** | **str** |  | 
**comment** | **str** |  | [optional] 

## Example

```python
from braidrun_sdk.models.approval_webhook_request import ApprovalWebhookRequest

# TODO update the JSON string below
json = "{}"
# create an instance of ApprovalWebhookRequest from a JSON string
approval_webhook_request_instance = ApprovalWebhookRequest.from_json(json)
# print the JSON string representation of the object
print(ApprovalWebhookRequest.to_json())

# convert the object into a dict
approval_webhook_request_dict = approval_webhook_request_instance.to_dict()
# create an instance of ApprovalWebhookRequest from a dict
approval_webhook_request_from_dict = ApprovalWebhookRequest.from_dict(approval_webhook_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


