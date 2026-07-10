
# ApprovalWebhookResult

Result of an approval webhook. On success `ok` is true and the decision is echoed back; on failure `ok` is false with an `error` message. 

## Properties

Name | Type
------------ | -------------
`ok` | boolean
`approvalId` | string
`decision` | string
`error` | string

## Example

```typescript
import type { ApprovalWebhookResult } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "ok": null,
  "approvalId": null,
  "decision": null,
  "error": null,
} satisfies ApprovalWebhookResult

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ApprovalWebhookResult
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


