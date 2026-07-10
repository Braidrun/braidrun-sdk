# braidrun_sdk.model.StepResult

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**stepName** | **String** |  | 
**status** | **String** |  | 
**output** | **String** |  | [optional] 
**error** | **String** |  | [optional] 
**startedAt** | **int** |  | 
**completedAt** | **int** |  | [optional] 
**duration** | **int** |  | [optional] 
**agentName** | **String** |  | [optional] 
**retries** | **int** |  | [optional] 
**events** | [**List<AgentEventDto>**](AgentEventDto.md) |  | [optional] [default to const []]
**stepType** | **String** |  | [optional] [default to 'normal']
**artifacts** | [**List<ArtifactDto>**](ArtifactDto.md) |  | [optional] [default to const []]
**groupChatMessages** | [**List<Map<String, Object>>**](Map.md) | Group-chat messages emitted by the step (opaque structure). | [optional] [default to const []]
**iterationInfo** | **Map<String, Object>** | repeat_until iteration info (opaque structure). | [optional] 
**delegationRecords** | [**List<Map<String, Object>>**](Map.md) | agent_based delegation records (opaque structure). | [optional] [default to const []]
**parentStepName** | **String** |  | [optional] 
**subWorkflowName** | **String** |  | [optional] 
**producedVariables** | **Map<String, String>** | A map of string keys to string values. | [optional] [default to const {}]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


