# WebhookRegistration

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**workflowId** | **String** |  | 
**ownerId** | **String** |  | 
**name** | **String** |  | 
**description** | **String** |  | [optional] 
**secretKey** | **String** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional] 
**apiKeyId** | **String** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  | [optional] 
**enabled** | **Bool** |  | 
**allowedSourceIps** | **[String]** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional] 
**variableMapping** | **[String: String]** | Maps payload fields to workflow input variables. | [optional] 
**createdAt** | **Int64** |  | [optional] 
**updatedAt** | **Int64** |  | [optional] 
**lastTriggeredAt** | **Int64** |  | [optional] 
**triggerCount** | **Int64** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


