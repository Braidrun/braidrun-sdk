# braidrun_sdk.model.UpdateWebhookRequest

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**secretKey** | **String** |  | [optional] 
**apiKeyId** | **String** |  | [optional] 
**clearApiKeyId** | **bool** | Pass `true` to clear `apiKeyId` and switch to legacy HMAC auth. | [optional] 
**enabled** | **bool** |  | [optional] 
**allowedSourceIps** | **List<String>** |  | [optional] [default to const []]
**variableMapping** | **Map<String, String>** |  | [optional] [default to const {}]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


