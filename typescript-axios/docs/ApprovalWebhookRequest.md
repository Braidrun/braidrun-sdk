# ApprovalWebhookRequest

Body for recording an approval decision via webhook.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**approvalId** | **string** |  | [default to undefined]
**decision** | **string** |  | [default to undefined]
**comment** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { ApprovalWebhookRequest } from 'braidrun-sdk-axios';

const instance: ApprovalWebhookRequest = {
    approvalId,
    decision,
    comment,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
