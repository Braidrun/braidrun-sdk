
# CreateWebhookRequest


## Properties

Name | Type
------------ | -------------
`workflowId` | string
`name` | string
`description` | string
`secretKey` | string
`apiKeyId` | string
`enabled` | boolean
`allowedSourceIps` | Array&lt;string&gt;
`variableMapping` | { [key: string]: string; }

## Example

```typescript
import type { CreateWebhookRequest } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "workflowId": null,
  "name": null,
  "description": null,
  "secretKey": null,
  "apiKeyId": null,
  "enabled": null,
  "allowedSourceIps": null,
  "variableMapping": null,
} satisfies CreateWebhookRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as CreateWebhookRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


