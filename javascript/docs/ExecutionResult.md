# BraidrunSdk.ExecutionResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **String** |  | 
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflowId** | **String** |  | 
**stepResults** | [**{String: StepResult}**](StepResult.md) |  | [optional] 
**startedAt** | **Number** |  | 
**completedAt** | **Number** |  | [optional] 
**duration** | **Number** | Total run duration in milliseconds. | [optional] 
**error** | **String** |  | [optional] 
**recoveredFailureSteps** | **[String]** |  | [optional] 
**debugState** | **{String: Object}** | An arbitrary JSON object. | [optional] 


