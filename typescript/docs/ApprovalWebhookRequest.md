
# ApprovalWebhookRequest

Body for recording an approval decision via webhook.

## Properties

Name | Type
------------ | -------------
`approvalId` | string
`decision` | string
`comment` | string

## Example

```typescript
import type { ApprovalWebhookRequest } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "approvalId": null,
  "decision": null,
  "comment": null,
} satisfies ApprovalWebhookRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ApprovalWebhookRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


