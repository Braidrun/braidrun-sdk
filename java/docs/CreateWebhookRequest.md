

# CreateWebhookRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**workflowId** | **String** |  |  |
|**name** | **String** |  |  |
|**description** | **String** |  |  [optional] |
|**secretKey** | **String** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. |  [optional] |
|**apiKeyId** | **String** | Bind the webhook to this API key (preferred). |  [optional] |
|**enabled** | **Boolean** |  |  [optional] |
|**allowedSourceIps** | **List&lt;String&gt;** |  |  [optional] |
|**variableMapping** | **Map&lt;String, String&gt;** | A map of string keys to string values. |  [optional] |



