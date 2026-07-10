
# ListWebhooks200Response


## Properties

Name | Type
------------ | -------------
`items` | [Array&lt;WebhookRegistration&gt;](WebhookRegistration.md)
`total` | number
`page` | number
`size` | number

## Example

```typescript
import type { ListWebhooks200Response } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "items": null,
  "total": null,
  "page": null,
  "size": null,
} satisfies ListWebhooks200Response

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ListWebhooks200Response
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


