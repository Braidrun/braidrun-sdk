# WebhookTriggerResponse

Returned when a webhook successfully starts an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **string** |  | [default to undefined]
**webhookId** | **string** |  | [default to undefined]
**workflowId** | **string** |  | [default to undefined]
**status** | **string** |  | [default to undefined]
**startedAt** | **number** |  | [default to undefined]

## Example

```typescript
import { WebhookTriggerResponse } from 'braidrun-sdk-axios';

const instance: WebhookTriggerResponse = {
    executionId,
    webhookId,
    workflowId,
    status,
    startedAt,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
