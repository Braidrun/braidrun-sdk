
# ApprovalRecord

A manual approval raised by an execution.

## Properties

Name | Type
------------ | -------------
`id` | string
`executionId` | string
`workflowId` | string
`workflowName` | string
`stepName` | string
`ownerId` | string
`status` | [ApprovalStatusEnum](ApprovalStatusEnum.md)
`approvers` | Array&lt;string&gt;
`approvalMessage` | string
`timeout` | number
`decidedBy` | string
`decisionComment` | string
`createdAt` | number
`decidedAt` | number
`expiresAt` | number
`parentStepPath` | string
`reviewableGroups` | [Array&lt;ApprovalReviewableGroup&gt;](ApprovalReviewableGroup.md)
`editedItems` | { [key: string]: Array&lt;any&gt;; }

## Example

```typescript
import type { ApprovalRecord } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "executionId": null,
  "workflowId": null,
  "workflowName": null,
  "stepName": null,
  "ownerId": null,
  "status": null,
  "approvers": null,
  "approvalMessage": null,
  "timeout": null,
  "decidedBy": null,
  "decisionComment": null,
  "createdAt": null,
  "decidedAt": null,
  "expiresAt": null,
  "parentStepPath": null,
  "reviewableGroups": null,
  "editedItems": null,
} satisfies ApprovalRecord

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ApprovalRecord
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


