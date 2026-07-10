# ExecutionResult

Terminal result of an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **string** |  | [default to undefined]
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | [default to undefined]
**workflowId** | **string** |  | [default to undefined]
**stepResults** | [**{ [key: string]: StepResult; }**](StepResult.md) |  | [optional] [default to undefined]
**startedAt** | **number** |  | [default to undefined]
**completedAt** | **number** |  | [optional] [default to undefined]
**duration** | **number** | Total run duration in milliseconds. | [optional] [default to undefined]
**error** | **string** |  | [optional] [default to undefined]
**recoveredFailureSteps** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**debugState** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]

## Example

```typescript
import { ExecutionResult } from 'braidrun-sdk-axios';

const instance: ExecutionResult = {
    executionId,
    status,
    workflowId,
    stepResults,
    startedAt,
    completedAt,
    duration,
    error,
    recoveredFailureSteps,
    debugState,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
