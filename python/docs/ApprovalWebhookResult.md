# ApprovalWebhookResult

Result of an approval webhook. On success `ok` is true and the decision is echoed back; on failure `ok` is false with an `error` message. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**approval_id** | **str** |  | [optional] 
**decision** | **str** |  | [optional] 
**error** | **str** |  | [optional] 

## Example

```python
from braidrun_sdk.models.approval_webhook_result import ApprovalWebhookResult

# TODO update the JSON string below
json = "{}"
# create an instance of ApprovalWebhookResult from a JSON string
approval_webhook_result_instance = ApprovalWebhookResult.from_json(json)
# print the JSON string representation of the object
print(ApprovalWebhookResult.to_json())

# convert the object into a dict
approval_webhook_result_dict = approval_webhook_result_instance.to_dict()
# create an instance of ApprovalWebhookResult from a dict
approval_webhook_result_from_dict = ApprovalWebhookResult.from_dict(approval_webhook_result_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


