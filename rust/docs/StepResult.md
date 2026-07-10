# StepResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**step_name** | **String** |  | 
**status** | **String** |  | 
**output** | Option<**String**> |  | [optional]
**error** | Option<**String**> |  | [optional]
**started_at** | **i64** |  | 
**completed_at** | Option<**i64**> |  | [optional]
**duration** | Option<**i64**> |  | [optional]
**agent_name** | Option<**String**> |  | [optional]
**retries** | Option<**i32**> |  | [optional]
**events** | Option<[**Vec<models::AgentEventDto>**](AgentEventDto.md)> |  | [optional]
**step_type** | Option<**String**> |  | [optional][default to normal]
**artifacts** | Option<[**Vec<models::ArtifactDto>**](ArtifactDto.md)> |  | [optional]
**group_chat_messages** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | Group-chat messages emitted by the step (opaque structure). | [optional]
**iteration_info** | Option<**std::collections::HashMap<String, serde_json::Value>**> | repeat_until iteration info (opaque structure). | [optional]
**delegation_records** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | agent_based delegation records (opaque structure). | [optional]
**parent_step_name** | Option<**String**> |  | [optional]
**sub_workflow_name** | Option<**String**> |  | [optional]
**produced_variables** | Option<**std::collections::HashMap<String, String>**> | A map of string keys to string values. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


