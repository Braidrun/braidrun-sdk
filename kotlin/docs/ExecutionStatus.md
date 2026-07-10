
# ExecutionStatus

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **executionId** | **kotlin.String** |  |  |
| **status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  |  |
| **workflowId** | **kotlin.String** |  |  |
| **startedAt** | **kotlin.Long** |  |  |
| **currentStep** | **kotlin.String** |  |  [optional] |
| **completedSteps** | **kotlin.Int** |  |  [optional] |
| **totalSteps** | **kotlin.Int** |  |  [optional] |
| **progress** | **kotlin.Double** | Fraction complete, 0.0–1.0. |  [optional] |
| **completedAt** | **kotlin.Long** |  |  [optional] |
| **error** | **kotlin.String** |  |  [optional] |
| **stepResults** | [**kotlin.collections.Map&lt;kotlin.String, StepResult&gt;**](StepResult.md) | Per-step results keyed by step name. |  [optional] |
| **recoveredFailureSteps** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **debugState** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **autoResumeAttemptCount** | **kotlin.Int** |  |  [optional] |
| **executingOnNode** | **kotlin.String** |  |  [optional] |
| **lastHeartbeatAt** | **kotlin.Long** |  |  [optional] |
| **ownerId** | **kotlin.String** |  |  [optional] |
| **externalMessages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  |  [optional] |



