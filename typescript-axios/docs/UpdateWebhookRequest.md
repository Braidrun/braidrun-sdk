# UpdateWebhookRequest

Partial update. Only fields present are changed. `null` values are ignored except `clearApiKeyId`, which detaches a bound API key. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  | [optional] [default to undefined]
**description** | **string** |  | [optional] [default to undefined]
**secretKey** | **string** |  | [optional] [default to undefined]
**apiKeyId** | **string** |  | [optional] [default to undefined]
**clearApiKeyId** | **boolean** | Pass &#x60;true&#x60; to clear &#x60;apiKeyId&#x60; and switch to legacy HMAC auth. | [optional] [default to undefined]
**enabled** | **boolean** |  | [optional] [default to undefined]
**allowedSourceIps** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**variableMapping** | **{ [key: string]: string; }** |  | [optional] [default to undefined]

## Example

```typescript
import { UpdateWebhookRequest } from 'braidrun-sdk-axios';

const instance: UpdateWebhookRequest = {
    name,
    description,
    secretKey,
    apiKeyId,
    clearApiKeyId,
    enabled,
    allowedSourceIps,
    variableMapping,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
