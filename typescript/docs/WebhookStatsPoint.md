
# WebhookStatsPoint


## Properties

Name | Type
------------ | -------------
`bucketStart` | number
`bucketEnd` | number
`total` | number
`succeeded` | number
`failed` | number

## Example

```typescript
import type { WebhookStatsPoint } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "bucketStart": null,
  "bucketEnd": null,
  "total": null,
  "succeeded": null,
  "failed": null,
} satisfies WebhookStatsPoint

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WebhookStatsPoint
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


