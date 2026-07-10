

# WebhookRegistration

A webhook binding an inbound trigger URL to a workflow.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**workflowId** | **String** |  |  |
|**ownerId** | **String** |  |  |
|**name** | **String** |  |  |
|**description** | **String** |  |  [optional] |
|**secretKey** | **String** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). |  [optional] |
|**apiKeyId** | **String** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  |  [optional] |
|**enabled** | **Boolean** |  |  |
|**allowedSourceIps** | **List&lt;String&gt;** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. |  [optional] |
|**variableMapping** | **Map&lt;String, String&gt;** | Maps payload fields to workflow input variables. |  [optional] |
|**createdAt** | **Long** |  |  [optional] |
|**updatedAt** | **Long** |  |  [optional] |
|**lastTriggeredAt** | **Long** |  |  [optional] |
|**triggerCount** | **Long** |  |  [optional] |



