
# WorkflowListEnvelope

Un-paginated workflow list (returned when no page/size is sent).

## Properties

Name | Type
------------ | -------------
`workflows` | [Array&lt;WorkflowDto&gt;](WorkflowDto.md)
`total` | number

## Example

```typescript
import type { WorkflowListEnvelope } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "workflows": null,
  "total": null,
} satisfies WorkflowListEnvelope

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WorkflowListEnvelope
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


