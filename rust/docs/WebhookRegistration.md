# WebhookRegistration

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**workflow_id** | **String** |  | 
**owner_id** | **String** |  | 
**name** | **String** |  | 
**description** | Option<**String**> |  | [optional]
**secret_key** | Option<**String**> | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional]
**api_key_id** | Option<**String**> | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope `WEBHOOK_TRIGGER`). Null = legacy HMAC mode.  | [optional]
**enabled** | **bool** |  | 
**allowed_source_ips** | Option<**Vec<String>**> | Source IP allow-list (exact IPs or CIDR ranges). Empty = no restriction. | [optional]
**variable_mapping** | Option<**std::collections::HashMap<String, String>**> | Maps payload fields to workflow input variables. | [optional]
**created_at** | Option<**i64**> |  | [optional]
**updated_at** | Option<**i64**> |  | [optional]
**last_triggered_at** | Option<**i64**> |  | [optional]
**trigger_count** | Option<**i64**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


