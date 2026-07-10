
# CreateWebhookRequest

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **workflowId** | **kotlin.String** |  |  |
| **name** | **kotlin.String** |  |  |
| **description** | **kotlin.String** |  |  [optional] |
| **secretKey** | **kotlin.String** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. |  [optional] |
| **apiKeyId** | **kotlin.String** | Bind the webhook to this API key (preferred). |  [optional] |
| **enabled** | **kotlin.Boolean** |  |  [optional] |
| **allowedSourceIps** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **variableMapping** | **kotlin.collections.Map&lt;kotlin.String, kotlin.String&gt;** | A map of string keys to string values. |  [optional] |



