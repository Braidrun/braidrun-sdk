
# ExecutionResult

Terminal result of an execution.

## Properties

Name | Type
------------ | -------------
`executionId` | string
`status` | [ExecutionStatusEnum](ExecutionStatusEnum.md)
`workflowId` | string
`stepResults` | [{ [key: string]: StepResult; }](StepResult.md)
`startedAt` | number
`completedAt` | number
`duration` | number
`error` | string
`recoveredFailureSteps` | Array&lt;string&gt;
`debugState` | { [key: string]: any; }

## Example

```typescript
import type { ExecutionResult } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "executionId": null,
  "status": null,
  "workflowId": null,
  "stepResults": null,
  "startedAt": null,
  "completedAt": null,
  "duration": null,
  "error": null,
  "recoveredFailureSteps": null,
  "debugState": null,
} satisfies ExecutionResult

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ExecutionResult
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


