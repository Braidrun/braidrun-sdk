# BraidrunSdk.WebhookRegistration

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
**enabled** | **Boolean** |  | 
**allowedSourceIps** | **[String]** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional] 
**variableMapping** | **{String: String}** | Maps payload fields to workflow input variables. | [optional] 
**createdAt** | **Number** |  | [optional] 
**updatedAt** | **Number** |  | [optional] 
**lastTriggeredAt** | **Number** |  | [optional] 
**triggerCount** | **Number** |  | [optional] 


