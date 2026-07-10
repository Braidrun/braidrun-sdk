
# StepResult

Result of a single workflow step.

## Properties

Name | Type
------------ | -------------
`stepName` | string
`status` | string
`output` | string
`error` | string
`startedAt` | number
`completedAt` | number
`duration` | number
`agentName` | string
`retries` | number
`events` | [Array&lt;AgentEventDto&gt;](AgentEventDto.md)
`stepType` | string
`artifacts` | [Array&lt;ArtifactDto&gt;](ArtifactDto.md)
`groupChatMessages` | Array&lt;{ [key: string]: any; }&gt;
`iterationInfo` | { [key: string]: any; }
`delegationRecords` | Array&lt;{ [key: string]: any; }&gt;
`parentStepName` | string
`subWorkflowName` | string
`producedVariables` | { [key: string]: string; }

## Example

```typescript
import type { StepResult } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "stepName": null,
  "status": null,
  "output": null,
  "error": null,
  "startedAt": null,
  "completedAt": null,
  "duration": null,
  "agentName": null,
  "retries": null,
  "events": null,
  "stepType": null,
  "artifacts": null,
  "groupChatMessages": null,
  "iterationInfo": null,
  "delegationRecords": null,
  "parentStepName": null,
  "subWorkflowName": null,
  "producedVariables": null,
} satisfies StepResult

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as StepResult
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


