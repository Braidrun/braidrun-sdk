# ExecutionResponse

Returned when an execution is accepted.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **string** |  | [default to undefined]
**status** | **string** |  | [default to undefined]
**workflowId** | **string** |  | [default to undefined]
**startedAt** | **number** | Start time (epoch ms). | [default to undefined]

## Example

```typescript
import { ExecutionResponse } from 'braidrun-sdk-axios';

const instance: ExecutionResponse = {
    executionId,
    status,
    workflowId,
    startedAt,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
