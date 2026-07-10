# braidrun_sdk.model.ExecutionStatus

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
**currentStep** | **String** |  | [optional] 
**completedSteps** | **int** |  | [optional] 
**totalSteps** | **int** |  | [optional] 
**progress** | **double** | Fraction complete, 0.0–1.0. | [optional] 
**startedAt** | **int** |  | 
**completedAt** | **int** |  | [optional] 
**error** | **String** |  | [optional] 
**stepResults** | [**Map<String, StepResult>**](StepResult.md) | Per-step results keyed by step name. | [optional] [default to const {}]
**recoveredFailureSteps** | **List<String>** |  | [optional] [default to const []]
**debugState** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**autoResumeAttemptCount** | **int** |  | [optional] 
**executingOnNode** | **String** |  | [optional] 
**lastHeartbeatAt** | **int** |  | [optional] 
**ownerId** | **String** |  | [optional] 
**externalMessages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


