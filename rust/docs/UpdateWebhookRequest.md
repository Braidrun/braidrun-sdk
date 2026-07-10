# UpdateWebhookRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | Option<**String**> |  | [optional]
**description** | Option<**String**> |  | [optional]
**secret_key** | Option<**String**> |  | [optional]
**api_key_id** | Option<**String**> |  | [optional]
**clear_api_key_id** | Option<**bool**> | Pass `true` to clear `apiKeyId` and switch to legacy HMAC auth. | [optional]
**enabled** | Option<**bool**> |  | [optional]
**allowed_source_ips** | Option<**Vec<String>**> |  | [optional]
**variable_mapping** | Option<**std::collections::HashMap<String, String>**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


