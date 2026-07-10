# CreateWebhookRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflowId** | **String** |  | 
**name** | **String** |  | 
**description** | **String** |  | [optional] 
**secretKey** | **String** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. | [optional] 
**apiKeyId** | **String** | Bind the webhook to this API key (preferred). | [optional] 
**enabled** | **Bool** |  | [optional] 
**allowedSourceIps** | **[String]** |  | [optional] 
**variableMapping** | **[String: String]** | A map of string keys to string values. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


