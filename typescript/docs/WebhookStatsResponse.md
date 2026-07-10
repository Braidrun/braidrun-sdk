
# WebhookStatsResponse

Time-bucketed delivery statistics for a webhook.

## Properties

Name | Type
------------ | -------------
`range` | string
`granularity` | string
`from` | number
`to` | number
`total` | number
`succeeded` | number
`failed` | number
`successRate` | number
`failureRate` | number
`lifetimeTotal` | number
`lastTriggeredAt` | number
`avgDurationMs` | number
`p95DurationMs` | number
`avgPayloadBytes` | number
`peakBucket` | [WebhookStatsPoint](WebhookStatsPoint.md)
`points` | [Array&lt;WebhookStatsPoint&gt;](WebhookStatsPoint.md)
`failuresByReason` | [Array&lt;WebhookStatsBreakdownItem&gt;](WebhookStatsBreakdownItem.md)
`statusCodes` | [Array&lt;WebhookStatsBreakdownItem&gt;](WebhookStatsBreakdownItem.md)
`authModes` | [Array&lt;WebhookStatsBreakdownItem&gt;](WebhookStatsBreakdownItem.md)
`topClientIps` | [Array&lt;WebhookStatsBreakdownItem&gt;](WebhookStatsBreakdownItem.md)
`topUserAgents` | [Array&lt;WebhookStatsBreakdownItem&gt;](WebhookStatsBreakdownItem.md)
`recentEvents` | [Array&lt;WebhookStatsRecentEvent&gt;](WebhookStatsRecentEvent.md)

## Example

```typescript
import type { WebhookStatsResponse } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "range": null,
  "granularity": null,
  "from": null,
  "to": null,
  "total": null,
  "succeeded": null,
  "failed": null,
  "successRate": null,
  "failureRate": null,
  "lifetimeTotal": null,
  "lastTriggeredAt": null,
  "avgDurationMs": null,
  "p95DurationMs": null,
  "avgPayloadBytes": null,
  "peakBucket": null,
  "points": null,
  "failuresByReason": null,
  "statusCodes": null,
  "authModes": null,
  "topClientIps": null,
  "topUserAgents": null,
  "recentEvents": null,
} satisfies WebhookStatsResponse

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WebhookStatsResponse
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


