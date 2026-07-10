

# ExecutionStatus

Current status of an execution.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**executionId** | **String** |  |  |
|**status** | **ExecutionStatusEnum** |  |  |
|**workflowId** | **String** |  |  |
|**currentStep** | **String** |  |  [optional] |
|**completedSteps** | **Integer** |  |  [optional] |
|**totalSteps** | **Integer** |  |  [optional] |
|**progress** | **Double** | Fraction complete, 0.0–1.0. |  [optional] |
|**startedAt** | **Long** |  |  |
|**completedAt** | **Long** |  |  [optional] |
|**error** | **String** |  |  [optional] |
|**stepResults** | [**Map&lt;String, StepResult&gt;**](StepResult.md) | Per-step results keyed by step name. |  [optional] |
|**recoveredFailureSteps** | **List&lt;String&gt;** |  |  [optional] |
|**debugState** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**autoResumeAttemptCount** | **Integer** |  |  [optional] |
|**executingOnNode** | **String** |  |  [optional] |
|**lastHeartbeatAt** | **Long** |  |  [optional] |
|**ownerId** | **String** |  |  [optional] |
|**externalMessages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  |  [optional] |



