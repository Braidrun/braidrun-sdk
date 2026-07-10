# ExecutionStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**execution_id** | **String** |  | 
**status** | [**models::ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**workflow_id** | **String** |  | 
**current_step** | Option<**String**> |  | [optional]
**completed_steps** | Option<**i32**> |  | [optional]
**total_steps** | Option<**i32**> |  | [optional]
**progress** | Option<**f64**> | Fraction complete, 0.0–1.0. | [optional]
**started_at** | **i64** |  | 
**completed_at** | Option<**i64**> |  | [optional]
**error** | Option<**String**> |  | [optional]
**step_results** | Option<[**std::collections::HashMap<String, models::StepResult>**](StepResult.md)> | Per-step results keyed by step name. | [optional]
**recovered_failure_steps** | Option<**Vec<String>**> |  | [optional]
**debug_state** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**auto_resume_attempt_count** | Option<**i32**> |  | [optional]
**executing_on_node** | Option<**String**> |  | [optional]
**last_heartbeat_at** | Option<**i64**> |  | [optional]
**owner_id** | Option<**String**> |  | [optional]
**external_messages** | Option<[**models::ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


