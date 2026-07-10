
# ExecutionResult

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **executionId** | **kotlin.String** |  |  |
| **status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  |  |
| **workflowId** | **kotlin.String** |  |  |
| **startedAt** | **kotlin.Long** |  |  |
| **stepResults** | [**kotlin.collections.Map&lt;kotlin.String, StepResult&gt;**](StepResult.md) |  |  [optional] |
| **completedAt** | **kotlin.Long** |  |  [optional] |
| **duration** | **kotlin.Long** | Total run duration in milliseconds. |  [optional] |
| **error** | **kotlin.String** |  |  [optional] |
| **recoveredFailureSteps** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **debugState** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |



