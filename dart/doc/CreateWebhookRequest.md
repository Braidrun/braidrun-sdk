# braidrun_sdk.model.CreateWebhookRequest

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflowId** | **String** |  | 
**name** | **String** |  | 
**description** | **String** |  | [optional] 
**secretKey** | **String** | Legacy HMAC secret. Prefer `apiKeyId`. | [optional] 
**apiKeyId** | **String** | Bind the webhook to this API key (preferred). | [optional] 
**enabled** | **bool** |  | [optional] 
**allowedSourceIps** | **List<String>** |  | [optional] [default to const []]
**variableMapping** | **Map<String, String>** | A map of string keys to string values. | [optional] [default to const {}]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


