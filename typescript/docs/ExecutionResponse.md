
# ExecutionResponse

Returned when an execution is accepted.

## Properties

Name | Type
------------ | -------------
`executionId` | string
`status` | string
`workflowId` | string
`startedAt` | number

## Example

```typescript
import type { ExecutionResponse } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "executionId": null,
  "status": null,
  "workflowId": null,
  "startedAt": null,
} satisfies ExecutionResponse

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ExecutionResponse
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


