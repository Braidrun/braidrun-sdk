

# UpdateWebhookRequest

Partial update. Only fields present are changed. `null` values are ignored except `clearApiKeyId`, which detaches a bound API key. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**name** | **String** |  |  [optional] |
|**description** | **String** |  |  [optional] |
|**secretKey** | **String** |  |  [optional] |
|**apiKeyId** | **String** |  |  [optional] |
|**clearApiKeyId** | **Boolean** | Pass &#x60;true&#x60; to clear &#x60;apiKeyId&#x60; and switch to legacy HMAC auth. |  [optional] |
|**enabled** | **Boolean** |  |  [optional] |
|**allowedSourceIps** | **List&lt;String&gt;** |  |  [optional] |
|**variableMapping** | **Map&lt;String, String&gt;** |  |  [optional] |



