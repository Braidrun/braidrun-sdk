
# ListWorkflows200Response


## Properties

Name | Type
------------ | -------------
`workflows` | [Array&lt;WorkflowDto&gt;](WorkflowDto.md)
`total` | number
`items` | [Array&lt;WorkflowDto&gt;](WorkflowDto.md)
`page` | number
`size` | number

## Example

```typescript
import type { ListWorkflows200Response } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "workflows": null,
  "total": null,
  "items": null,
  "page": null,
  "size": null,
} satisfies ListWorkflows200Response

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ListWorkflows200Response
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


