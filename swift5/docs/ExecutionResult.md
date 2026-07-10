# ExecutionResult

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**executionId** | **String** |  | 
**status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflowId** | **String** |  | 
**stepResults** | [String: StepResult] |  | [optional] 
**startedAt** | **Int64** |  | 
**completedAt** | **Int64** |  | [optional] 
**duration** | **Int64** | Total run duration in milliseconds. | [optional] 
**error** | **String** |  | [optional] 
**recoveredFailureSteps** | **[String]** |  | [optional] 
**debugState** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


