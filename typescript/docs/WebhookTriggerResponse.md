
# WebhookTriggerResponse

Returned when a webhook successfully starts an execution.

## Properties

Name | Type
------------ | -------------
`executionId` | string
`webhookId` | string
`workflowId` | string
`status` | string
`startedAt` | number

## Example

```typescript
import type { WebhookTriggerResponse } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "executionId": null,
  "webhookId": null,
  "workflowId": null,
  "status": null,
  "startedAt": null,
} satisfies WebhookTriggerResponse

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WebhookTriggerResponse
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


