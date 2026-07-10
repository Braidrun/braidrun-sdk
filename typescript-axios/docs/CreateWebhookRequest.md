# CreateWebhookRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflowId** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**description** | **string** |  | [optional] [default to undefined]
**secretKey** | **string** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. | [optional] [default to undefined]
**apiKeyId** | **string** | Bind the webhook to this API key (preferred). | [optional] [default to undefined]
**enabled** | **boolean** |  | [optional] [default to undefined]
**allowedSourceIps** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**variableMapping** | **{ [key: string]: string; }** | A map of string keys to string values. | [optional] [default to undefined]

## Example

```typescript
import { CreateWebhookRequest } from 'braidrun-sdk-axios';

const instance: CreateWebhookRequest = {
    workflowId,
    name,
    description,
    secretKey,
    apiKeyId,
    enabled,
    allowedSourceIps,
    variableMapping,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
