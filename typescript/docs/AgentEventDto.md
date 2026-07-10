
# AgentEventDto

A single monitoring event emitted during a step.

## Properties

Name | Type
------------ | -------------
`timestamp` | number
`type` | string
`category` | string
`subCategory` | string
`summary` | string
`detail` | string
`inputTokens` | number
`outputTokens` | number
`totalTokens` | number

## Example

```typescript
import type { AgentEventDto } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "timestamp": null,
  "type": null,
  "category": null,
  "subCategory": null,
  "summary": null,
  "detail": null,
  "inputTokens": null,
  "outputTokens": null,
  "totalTokens": null,
} satisfies AgentEventDto

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as AgentEventDto
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


