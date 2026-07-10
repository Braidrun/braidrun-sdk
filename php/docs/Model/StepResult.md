# StepResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**step_name** | **string** |  |
**status** | **string** |  |
**output** | **string** |  | [optional]
**error** | **string** |  | [optional]
**started_at** | **int** |  |
**completed_at** | **int** |  | [optional]
**duration** | **int** |  | [optional]
**agent_name** | **string** |  | [optional]
**retries** | **int** |  | [optional]
**events** | [**\OpenAPI\Client\Model\AgentEventDto[]**](AgentEventDto.md) |  | [optional]
**step_type** | **string** |  | [optional] [default to 'normal']
**artifacts** | [**\OpenAPI\Client\Model\ArtifactDto[]**](ArtifactDto.md) |  | [optional]
**group_chat_messages** | **array[]** | Group-chat messages emitted by the step (opaque structure). | [optional]
**iteration_info** | **array<string,mixed>** | repeat_until iteration info (opaque structure). | [optional]
**delegation_records** | **array[]** | agent_based delegation records (opaque structure). | [optional]
**parent_step_name** | **string** |  | [optional]
**sub_workflow_name** | **string** |  | [optional]
**produced_variables** | **array<string,string>** | A map of string keys to string values. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
