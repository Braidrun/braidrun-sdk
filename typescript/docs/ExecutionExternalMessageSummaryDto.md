
# ExecutionExternalMessageSummaryDto

Summary of outbound third-party chat messages during a run.

## Properties

Name | Type
------------ | -------------
`count` | number
`services` | Array&lt;string&gt;
`latestService` | string
`latestDirection` | string
`latestContent` | string
`latestAt` | number
`latestStepName` | string

## Example

```typescript
import type { ExecutionExternalMessageSummaryDto } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "count": null,
  "services": null,
  "latestService": null,
  "latestDirection": null,
  "latestContent": null,
  "latestAt": null,
  "latestStepName": null,
} satisfies ExecutionExternalMessageSummaryDto

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ExecutionExternalMessageSummaryDto
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


