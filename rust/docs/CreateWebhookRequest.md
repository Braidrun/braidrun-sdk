# CreateWebhookRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflow_id** | **String** |  | 
**name** | **String** |  | 
**description** | Option<**String**> |  | [optional]
**secret_key** | Option<**String**> | Legacy HMAC secret. Prefer `apiKeyId`. | [optional]
**api_key_id** | Option<**String**> | Bind the webhook to this API key (preferred). | [optional]
**enabled** | Option<**bool**> |  | [optional]
**allowed_source_ips** | Option<**Vec<String>**> |  | [optional]
**variable_mapping** | Option<**std::collections::HashMap<String, String>**> | A map of string keys to string values. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


