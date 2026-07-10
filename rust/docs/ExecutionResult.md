# ExecutionResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**execution_id** | **String** |  | 
**status** | [**models::ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflow_id** | **String** |  | 
**step_results** | Option<[**std::collections::HashMap<String, models::StepResult>**](StepResult.md)> |  | [optional]
**started_at** | **i64** |  | 
**completed_at** | Option<**i64**> |  | [optional]
**duration** | Option<**i64**> | Total run duration in milliseconds. | [optional]
**error** | Option<**String**> |  | [optional]
**recovered_failure_steps** | Option<**Vec<String>**> |  | [optional]
**debug_state** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


