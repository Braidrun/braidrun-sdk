
# WebhookStatsRecentEvent


## Properties

Name | Type
------------ | -------------
`id` | string
`createdAt` | number
`outcome` | string
`statusCode` | number
`message` | string
`failureReason` | string
`executionId` | string
`durationMs` | number
`payloadBytes` | number
`clientIp` | string
`userAgent` | string
`requestId` | string
`eventType` | string
`authMode` | string

## Example

```typescript
import type { WebhookStatsRecentEvent } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "createdAt": null,
  "outcome": null,
  "statusCode": null,
  "message": null,
  "failureReason": null,
  "executionId": null,
  "durationMs": null,
  "payloadBytes": null,
  "clientIp": null,
  "userAgent": null,
  "requestId": null,
  "eventType": null,
  "authMode": null,
} satisfies WebhookStatsRecentEvent

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WebhookStatsRecentEvent
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


