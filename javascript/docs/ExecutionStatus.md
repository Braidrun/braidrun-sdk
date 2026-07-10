# BraidrunSdk.ExecutionStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **String** |  | 
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflowId** | **String** |  | 
**currentStep** | **String** |  | [optional] 
**completedSteps** | **Number** |  | [optional] 
**totalSteps** | **Number** |  | [optional] 
**progress** | **Number** | Fraction complete, 0.0–1.0. | [optional] 
**startedAt** | **Number** |  | 
**completedAt** | **Number** |  | [optional] 
**error** | **String** |  | [optional] 
**stepResults** | [**{String: StepResult}**](StepResult.md) | Per-step results keyed by step name. | [optional] 
**recoveredFailureSteps** | **[String]** |  | [optional] 
**debugState** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**autoResumeAttemptCount** | **Number** |  | [optional] 
**executingOnNode** | **String** |  | [optional] 
**lastHeartbeatAt** | **Number** |  | [optional] 
**ownerId** | **String** |  | [optional] 
**externalMessages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] 


