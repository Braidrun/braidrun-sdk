# ExecutionStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**execution_id** | **string** |  |
**status** | [**\OpenAPI\Client\Model\ExecutionStatusEnum**](ExecutionStatusEnum.md) |  |
**workflow_id** | **string** |  |
**current_step** | **string** |  | [optional]
**completed_steps** | **int** |  | [optional]
**total_steps** | **int** |  | [optional]
**progress** | **float** | Fraction complete, 0.0–1.0. | [optional]
**started_at** | **int** |  |
**completed_at** | **int** |  | [optional]
**error** | **string** |  | [optional]
**step_results** | [**array<string,\OpenAPI\Client\Model\StepResult>**](StepResult.md) | Per-step results keyed by step name. | [optional]
**recovered_failure_steps** | **string[]** |  | [optional]
**debug_state** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**auto_resume_attempt_count** | **int** |  | [optional]
**executing_on_node** | **string** |  | [optional]
**last_heartbeat_at** | **int** |  | [optional]
**owner_id** | **string** |  | [optional]
**external_messages** | [**\OpenAPI\Client\Model\ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
