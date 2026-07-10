# WebhookRegistration

A webhook binding an inbound trigger URL to a workflow.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [default to undefined]
**workflowId** | **string** |  | [default to undefined]
**ownerId** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**description** | **string** |  | [optional] [default to undefined]
**secretKey** | **string** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional] [default to undefined]
**apiKeyId** | **string** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  | [optional] [default to undefined]
**enabled** | **boolean** |  | [default to undefined]
**allowedSourceIps** | **Array&lt;string&gt;** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional] [default to undefined]
**variableMapping** | **{ [key: string]: string; }** | Maps payload fields to workflow input variables. | [optional] [default to undefined]
**createdAt** | **number** |  | [optional] [default to undefined]
**updatedAt** | **number** |  | [optional] [default to undefined]
**lastTriggeredAt** | **number** |  | [optional] [default to undefined]
**triggerCount** | **number** |  | [optional] [default to undefined]

## Example

```typescript
import { WebhookRegistration } from 'braidrun-sdk-axios';

const instance: WebhookRegistration = {
    id,
    workflowId,
    ownerId,
    name,
    description,
    secretKey,
    apiKeyId,
    enabled,
    allowedSourceIps,
    variableMapping,
    createdAt,
    updatedAt,
    lastTriggeredAt,
    triggerCount,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
