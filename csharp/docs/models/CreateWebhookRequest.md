# Braidrun.Sdk.Model.CreateWebhookRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**WorkflowId** | **string** |  | 
**Name** | **string** |  | 
**Description** | **string** |  | [optional] 
**SecretKey** | **string** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. | [optional] 
**ApiKeyId** | **string** | Bind the webhook to this API key (preferred). | [optional] 
**Enabled** | **bool** |  | [optional] 
**AllowedSourceIps** | **List&lt;string&gt;** |  | [optional] 
**VariableMapping** | **Dictionary&lt;string, string&gt;** | A map of string keys to string values. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

