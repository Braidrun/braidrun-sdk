# ExecutionStatus

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **String** |  | 
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflowId** | **String** |  | 
**currentStep** | **String** |  | [optional] 
**completedSteps** | **Int** |  | [optional] 
**totalSteps** | **Int** |  | [optional] 
**progress** | **Double** | Fraction complete, 0.0–1.0. | [optional] 
**startedAt** | **Int64** |  | 
**completedAt** | **Int64** |  | [optional] 
**error** | **String** |  | [optional] 
**stepResults** | [String: StepResult] | Per-step results keyed by step name. | [optional] 
**recoveredFailureSteps** | **[String]** |  | [optional] 
**debugState** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**autoResumeAttemptCount** | **Int** |  | [optional] 
**executingOnNode** | **String** |  | [optional] 
**lastHeartbeatAt** | **Int64** |  | [optional] 
**ownerId** | **String** |  | [optional] 
**externalMessages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


