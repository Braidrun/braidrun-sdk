
# WebhookRegistration

A webhook binding an inbound trigger URL to a workflow.

## Properties

Name | Type
------------ | -------------
`id` | string
`workflowId` | string
`ownerId` | string
`name` | string
`description` | string
`secretKey` | string
`apiKeyId` | string
`enabled` | boolean
`allowedSourceIps` | Array&lt;string&gt;
`variableMapping` | { [key: string]: string; }
`createdAt` | number
`updatedAt` | number
`lastTriggeredAt` | number
`triggerCount` | number

## Example

```typescript
import type { WebhookRegistration } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "workflowId": null,
  "ownerId": null,
  "name": null,
  "description": null,
  "secretKey": null,
  "apiKeyId": null,
  "enabled": null,
  "allowedSourceIps": null,
  "variableMapping": null,
  "createdAt": null,
  "updatedAt": null,
  "lastTriggeredAt": null,
  "triggerCount": null,
} satisfies WebhookRegistration

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WebhookRegistration
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


