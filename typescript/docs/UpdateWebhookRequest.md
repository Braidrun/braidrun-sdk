
# UpdateWebhookRequest

Partial update. Only fields present are changed. `null` values are ignored except `clearApiKeyId`, which detaches a bound API key. 

## Properties

Name | Type
------------ | -------------
`name` | string
`description` | string
`secretKey` | string
`apiKeyId` | string
`clearApiKeyId` | boolean
`enabled` | boolean
`allowedSourceIps` | Array&lt;string&gt;
`variableMapping` | { [key: string]: string; }

## Example

```typescript
import type { UpdateWebhookRequest } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "description": null,
  "secretKey": null,
  "apiKeyId": null,
  "clearApiKeyId": null,
  "enabled": null,
  "allowedSourceIps": null,
  "variableMapping": null,
} satisfies UpdateWebhookRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as UpdateWebhookRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


