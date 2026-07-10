# ApprovalWebhookResult

Result of an approval webhook. On success `ok` is true and the decision is echoed back; on failure `ok` is false with an `error` message. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **boolean** |  | [default to undefined]
**approvalId** | **string** |  | [optional] [default to undefined]
**decision** | **string** |  | [optional] [default to undefined]
**error** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { ApprovalWebhookResult } from 'braidrun-sdk-axios';

const instance: ApprovalWebhookResult = {
    ok,
    approvalId,
    decision,
    error,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
