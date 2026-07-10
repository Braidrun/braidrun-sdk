
# ModelRegionRestrictedError

Returned when a workflow uses a model that is not permitted in the caller\'s region. 

## Properties

Name | Type
------------ | -------------
`error` | string
`code` | string
`countryCode` | string
`policy` | string
`sourceUrl` | string

## Example

```typescript
import type { ModelRegionRestrictedError } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "error": null,
  "code": model_region_restricted,
  "countryCode": null,
  "policy": null,
  "sourceUrl": null,
} satisfies ModelRegionRestrictedError

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ModelRegionRestrictedError
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


