
# ExecutionStatus

Current status of an execution.

## Properties

Name | Type
------------ | -------------
`executionId` | string
`status` | [ExecutionStatusEnum](ExecutionStatusEnum.md)
`workflowId` | string
`currentStep` | string
`completedSteps` | number
`totalSteps` | number
`progress` | number
`startedAt` | number
`completedAt` | number
`error` | string
`stepResults` | [{ [key: string]: StepResult; }](StepResult.md)
`recoveredFailureSteps` | Array&lt;string&gt;
`debugState` | { [key: string]: any; }
`autoResumeAttemptCount` | number
`executingOnNode` | string
`lastHeartbeatAt` | number
`ownerId` | string
`externalMessages` | [ExecutionExternalMessageSummaryDto](ExecutionExternalMessageSummaryDto.md)

## Example

```typescript
import type { ExecutionStatus } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "executionId": null,
  "status": null,
  "workflowId": null,
  "currentStep": null,
  "completedSteps": null,
  "totalSteps": null,
  "progress": null,
  "startedAt": null,
  "completedAt": null,
  "error": null,
  "stepResults": null,
  "recoveredFailureSteps": null,
  "debugState": null,
  "autoResumeAttemptCount": null,
  "executingOnNode": null,
  "lastHeartbeatAt": null,
  "ownerId": null,
  "externalMessages": null,
} satisfies ExecutionStatus

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ExecutionStatus
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


