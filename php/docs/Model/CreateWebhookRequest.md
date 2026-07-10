# CreateWebhookRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflow_id** | **string** |  |
**name** | **string** |  |
**description** | **string** |  | [optional]
**secret_key** | **string** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. | [optional]
**api_key_id** | **string** | Bind the webhook to this API key (preferred). | [optional]
**enabled** | **bool** |  | [optional]
**allowed_source_ips** | **string[]** |  | [optional]
**variable_mapping** | **array<string,string>** | A map of string keys to string values. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
