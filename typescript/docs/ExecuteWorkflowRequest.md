
# ExecuteWorkflowRequest

Body for starting a workflow execution via the Open Platform API.

## Properties

Name | Type
------------ | -------------
`inputs` | { [key: string]: string; }
`enableMonitoring` | boolean

## Example

```typescript
import type { ExecuteWorkflowRequest } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "inputs": null,
  "enableMonitoring": null,
} satisfies ExecuteWorkflowRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ExecuteWorkflowRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


