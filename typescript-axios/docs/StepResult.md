# StepResult

Result of a single workflow step.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**stepName** | **string** |  | [default to undefined]
**status** | **string** |  | [default to undefined]
**output** | **string** |  | [optional] [default to undefined]
**error** | **string** |  | [optional] [default to undefined]
**startedAt** | **number** |  | [default to undefined]
**completedAt** | **number** |  | [optional] [default to undefined]
**duration** | **number** |  | [optional] [default to undefined]
**agentName** | **string** |  | [optional] [default to undefined]
**retries** | **number** |  | [optional] [default to undefined]
**events** | [**Array&lt;AgentEventDto&gt;**](AgentEventDto.md) |  | [optional] [default to undefined]
**stepType** | **string** |  | [optional] [default to 'normal']
**artifacts** | [**Array&lt;ArtifactDto&gt;**](ArtifactDto.md) |  | [optional] [default to undefined]
**groupChatMessages** | **Array&lt;{ [key: string]: any; }&gt;** | Group-chat messages emitted by the step (opaque structure). | [optional] [default to undefined]
**iterationInfo** | **{ [key: string]: any; }** | repeat_until iteration info (opaque structure). | [optional] [default to undefined]
**delegationRecords** | **Array&lt;{ [key: string]: any; }&gt;** | agent_based delegation records (opaque structure). | [optional] [default to undefined]
**parentStepName** | **string** |  | [optional] [default to undefined]
**subWorkflowName** | **string** |  | [optional] [default to undefined]
**producedVariables** | **{ [key: string]: string; }** | A map of string keys to string values. | [optional] [default to undefined]

## Example

```typescript
import { StepResult } from 'braidrun-sdk-axios';

const instance: StepResult = {
    stepName,
    status,
    output,
    error,
    startedAt,
    completedAt,
    duration,
    agentName,
    retries,
    events,
    stepType,
    artifacts,
    groupChatMessages,
    iterationInfo,
    delegationRecords,
    parentStepName,
    subWorkflowName,
    producedVariables,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
