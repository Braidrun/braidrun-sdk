
# ModuleInputSpecDto


## Properties

Name | Type
------------ | -------------
`name` | string
`type` | string
`required` | boolean
`_default` | string
`description` | string
`example` | string
`mapsToVariable` | string
`allowedValues` | Array&lt;string&gt;
`min` | number
`max` | number

## Example

```typescript
import type { ModuleInputSpecDto } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "type": null,
  "required": null,
  "_default": null,
  "description": null,
  "example": null,
  "mapsToVariable": null,
  "allowedValues": null,
  "min": null,
  "max": null,
} satisfies ModuleInputSpecDto

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ModuleInputSpecDto
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


