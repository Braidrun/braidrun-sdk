
# WorkflowModuleContractDto

Declares a workflow as a reusable module with a typed input/output contract. 

## Properties

Name | Type
------------ | -------------
`enabled` | boolean
`displayName` | string
`description` | string
`category` | string
`icon` | string
`tags` | Array&lt;string&gt;
`inputs` | [Array&lt;ModuleInputSpecDto&gt;](ModuleInputSpecDto.md)
`outputs` | [Array&lt;ModuleOutputSpecDto&gt;](ModuleOutputSpecDto.md)
`contractVersion` | string
`deprecated` | boolean
`deprecationNote` | string
`examples` | [Array&lt;ModuleUsageExampleDto&gt;](ModuleUsageExampleDto.md)

## Example

```typescript
import type { WorkflowModuleContractDto } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "enabled": null,
  "displayName": null,
  "description": null,
  "category": null,
  "icon": null,
  "tags": null,
  "inputs": null,
  "outputs": null,
  "contractVersion": null,
  "deprecated": null,
  "deprecationNote": null,
  "examples": null,
} satisfies WorkflowModuleContractDto

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WorkflowModuleContractDto
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


