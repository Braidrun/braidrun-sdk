
# ArtifactDto

Metadata for a single artifact produced by an execution.

## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`path` | string
`type` | string
`size` | number
`downloadUrl` | string
`previewable` | boolean
`storageKey` | string

## Example

```typescript
import type { ArtifactDto } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "path": null,
  "type": null,
  "size": null,
  "downloadUrl": null,
  "previewable": null,
  "storageKey": null,
} satisfies ArtifactDto

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ArtifactDto
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


