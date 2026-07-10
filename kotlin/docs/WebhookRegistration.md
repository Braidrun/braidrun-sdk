
# WebhookRegistration

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **workflowId** | **kotlin.String** |  |  |
| **ownerId** | **kotlin.String** |  |  |
| **name** | **kotlin.String** |  |  |
| **enabled** | **kotlin.Boolean** |  |  |
| **description** | **kotlin.String** |  |  [optional] |
| **secretKey** | **kotlin.String** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). |  [optional] |
| **apiKeyId** | **kotlin.String** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  |  [optional] |
| **allowedSourceIps** | **kotlin.collections.List&lt;kotlin.String&gt;** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. |  [optional] |
| **variableMapping** | **kotlin.collections.Map&lt;kotlin.String, kotlin.String&gt;** | Maps payload fields to workflow input variables. |  [optional] |
| **createdAt** | **kotlin.Long** |  |  [optional] |
| **updatedAt** | **kotlin.Long** |  |  [optional] |
| **lastTriggeredAt** | **kotlin.Long** |  |  [optional] |
| **triggerCount** | **kotlin.Long** |  |  [optional] |



