# braidrun_sdk.model.ExecutionResult

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **String** |  | 
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflowId** | **String** |  | 
**stepResults** | [**Map<String, StepResult>**](StepResult.md) |  | [optional] [default to const {}]
**startedAt** | **int** |  | 
**completedAt** | **int** |  | [optional] 
**duration** | **int** | Total run duration in milliseconds. | [optional] 
**error** | **String** |  | [optional] 
**recoveredFailureSteps** | **List<String>** |  | [optional] [default to const []]
**debugState** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


