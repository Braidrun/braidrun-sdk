# Braidrun.Sdk.Model.ExecutionStatus
Current status of an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ExecutionId** | **string** |  | 
**Status** | **ExecutionStatusEnum** |  | 
**WorkflowId** | **string** |  | 
**StartedAt** | **long** |  | 
**CurrentStep** | **string** |  | [optional] 
**CompletedSteps** | **int** |  | [optional] 
**TotalSteps** | **int** |  | [optional] 
**Progress** | **double** | Fraction complete, 0.0–1.0. | [optional] 
**CompletedAt** | **long** |  | [optional] 
**Error** | **string** |  | [optional] 
**StepResults** | [**Dictionary&lt;string, StepResult&gt;**](StepResult.md) | Per-step results keyed by step name. | [optional] 
**RecoveredFailureSteps** | **List&lt;string&gt;** |  | [optional] 
**DebugState** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**AutoResumeAttemptCount** | **int** |  | [optional] 
**ExecutingOnNode** | **string** |  | [optional] 
**LastHeartbeatAt** | **long** |  | [optional] 
**OwnerId** | **string** |  | [optional] 
**ExternalMessages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

