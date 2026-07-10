

# ExecutionResult

Terminal result of an execution.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**executionId** | **String** |  |  |
|**status** | **ExecutionStatusEnum** |  |  |
|**workflowId** | **String** |  |  |
|**stepResults** | [**Map&lt;String, StepResult&gt;**](StepResult.md) |  |  [optional] |
|**startedAt** | **Long** |  |  |
|**completedAt** | **Long** |  |  [optional] |
|**duration** | **Long** | Total run duration in milliseconds. |  [optional] |
|**error** | **String** |  |  [optional] |
|**recoveredFailureSteps** | **List&lt;String&gt;** |  |  [optional] |
|**debugState** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |



