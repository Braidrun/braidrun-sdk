# Braidrun.Sdk.Model.ExecutionResult
Terminal result of an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ExecutionId** | **string** |  | 
**Status** | **ExecutionStatusEnum** |  | 
**WorkflowId** | **string** |  | 
**StartedAt** | **long** |  | 
**StepResults** | [**Dictionary&lt;string, StepResult&gt;**](StepResult.md) |  | [optional] 
**CompletedAt** | **long** |  | [optional] 
**Duration** | **long** | Total run duration in milliseconds. | [optional] 
**Error** | **string** |  | [optional] 
**RecoveredFailureSteps** | **List&lt;string&gt;** |  | [optional] 
**DebugState** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

