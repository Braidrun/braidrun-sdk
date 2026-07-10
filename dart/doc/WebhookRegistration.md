# braidrun_sdk.model.WebhookRegistration

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**workflowId** | **String** |  | 
**ownerId** | **String** |  | 
**name** | **String** |  | 
**description** | **String** |  | [optional] 
**secretKey** | **String** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional] 
**apiKeyId** | **String** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope `WEBHOOK_TRIGGER`). Null = legacy HMAC mode.  | [optional] 
**enabled** | **bool** |  | 
**allowedSourceIps** | **List<String>** | Source IP allow-list (exact IPs or CIDR ranges). Empty = no restriction. | [optional] [default to const []]
**variableMapping** | **Map<String, String>** | Maps payload fields to workflow input variables. | [optional] 
**createdAt** | **int** |  | [optional] 
**updatedAt** | **int** |  | [optional] 
**lastTriggeredAt** | **int** |  | [optional] 
**triggerCount** | **int** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


