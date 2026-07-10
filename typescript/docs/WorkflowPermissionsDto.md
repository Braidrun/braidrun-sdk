
# WorkflowPermissionsDto

Per-request permission matrix for the current caller.

## Properties

Name | Type
------------ | -------------
`canView` | boolean
`canExecute` | boolean
`canEdit` | boolean
`canShare` | boolean
`canDelete` | boolean

## Example

```typescript
import type { WorkflowPermissionsDto } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "canView": null,
  "canExecute": null,
  "canEdit": null,
  "canShare": null,
  "canDelete": null,
} satisfies WorkflowPermissionsDto

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WorkflowPermissionsDto
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


