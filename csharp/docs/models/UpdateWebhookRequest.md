# Braidrun.Sdk.Model.UpdateWebhookRequest
Partial update. Only fields present are changed. `null` values are ignored except `clearApiKeyId`, which detaches a bound API key. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** |  | [optional] 
**Description** | **string** |  | [optional] 
**SecretKey** | **string** |  | [optional] 
**ApiKeyId** | **string** |  | [optional] 
**ClearApiKeyId** | **bool** | Pass &#x60;true&#x60; to clear &#x60;apiKeyId&#x60; and switch to legacy HMAC auth. | [optional] 
**Enabled** | **bool** |  | [optional] 
**AllowedSourceIps** | **List&lt;string&gt;** |  | [optional] 
**VariableMapping** | **Dictionary&lt;string, string&gt;** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

