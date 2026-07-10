# WebhookRegistration

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**workflow_id** | **string** |  |
**owner_id** | **string** |  |
**name** | **string** |  |
**description** | **string** |  | [optional]
**secret_key** | **string** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional]
**api_key_id** | **string** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode. | [optional]
**enabled** | **bool** |  |
**allowed_source_ips** | **string[]** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional]
**variable_mapping** | **array<string,string>** | Maps payload fields to workflow input variables. | [optional]
**created_at** | **int** |  | [optional]
**updated_at** | **int** |  | [optional]
**last_triggered_at** | **int** |  | [optional]
**trigger_count** | **int** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
