# ExecutionResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**execution_id** | **string** |  |
**status** | [**\OpenAPI\Client\Model\ExecutionStatusEnum**](ExecutionStatusEnum.md) |  |
**workflow_id** | **string** |  |
**step_results** | [**array<string,\OpenAPI\Client\Model\StepResult>**](StepResult.md) |  | [optional]
**started_at** | **int** |  |
**completed_at** | **int** |  | [optional]
**duration** | **int** | Total run duration in milliseconds. | [optional]
**error** | **string** |  | [optional]
**recovered_failure_steps** | **string[]** |  | [optional]
**debug_state** | **array<string,mixed>** | An arbitrary JSON object. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
