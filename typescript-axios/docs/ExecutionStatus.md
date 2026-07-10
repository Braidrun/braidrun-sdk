# ExecutionStatus

Current status of an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **string** |  | [default to undefined]
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | [default to undefined]
**workflowId** | **string** |  | [default to undefined]
**currentStep** | **string** |  | [optional] [default to undefined]
**completedSteps** | **number** |  | [optional] [default to undefined]
**totalSteps** | **number** |  | [optional] [default to undefined]
**progress** | **number** | Fraction complete, 0.0–1.0. | [optional] [default to undefined]
**startedAt** | **number** |  | [default to undefined]
**completedAt** | **number** |  | [optional] [default to undefined]
**error** | **string** |  | [optional] [default to undefined]
**stepResults** | [**{ [key: string]: StepResult; }**](StepResult.md) | Per-step results keyed by step name. | [optional] [default to undefined]
**recoveredFailureSteps** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**debugState** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**autoResumeAttemptCount** | **number** |  | [optional] [default to undefined]
**executingOnNode** | **string** |  | [optional] [default to undefined]
**lastHeartbeatAt** | **number** |  | [optional] [default to undefined]
**ownerId** | **string** |  | [optional] [default to undefined]
**externalMessages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] [default to undefined]

## Example

```typescript
import { ExecutionStatus } from 'braidrun-sdk-axios';

const instance: ExecutionStatus = {
    executionId,
    status,
    workflowId,
    currentStep,
    completedSteps,
    totalSteps,
    progress,
    startedAt,
    completedAt,
    error,
    stepResults,
    recoveredFailureSteps,
    debugState,
    autoResumeAttemptCount,
    executingOnNode,
    lastHeartbeatAt,
    ownerId,
    externalMessages,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
