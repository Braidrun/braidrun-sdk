# Braidrun.Sdk.Model.WebhookRegistration
A webhook binding an inbound trigger URL to a workflow.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**WorkflowId** | **string** |  | 
**OwnerId** | **string** |  | 
**Name** | **string** |  | 
**Enabled** | **bool** |  | 
**Description** | **string** |  | [optional] 
**SecretKey** | **string** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional] 
**ApiKeyId** | **string** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  | [optional] 
**AllowedSourceIps** | **List&lt;string&gt;** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional] 
**VariableMapping** | **Dictionary&lt;string, string&gt;** | Maps payload fields to workflow input variables. | [optional] 
**CreatedAt** | **long** |  | [optional] 
**UpdatedAt** | **long** |  | [optional] 
**LastTriggeredAt** | **long** |  | [optional] 
**TriggerCount** | **long** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

