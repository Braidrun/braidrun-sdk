# StepResult

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**stepName** | **String** |  | 
**status** | **String** |  | 
**output** | **String** |  | [optional] 
**error** | **String** |  | [optional] 
**startedAt** | **Int64** |  | 
**completedAt** | **Int64** |  | [optional] 
**duration** | **Int64** |  | [optional] 
**agentName** | **String** |  | [optional] 
**retries** | **Int** |  | [optional] 
**events** | [AgentEventDto] |  | [optional] 
**stepType** | **String** |  | [optional] [default to "normal"]
**artifacts** | [ArtifactDto] |  | [optional] 
**groupChatMessages** | [Dictionary] | Group-chat messages emitted by the step (opaque structure). | [optional] 
**iterationInfo** | **[String: AnyCodable]** | repeat_until iteration info (opaque structure). | [optional] 
**delegationRecords** | [Dictionary] | agent_based delegation records (opaque structure). | [optional] 
**parentStepName** | **String** |  | [optional] 
**subWorkflowName** | **String** |  | [optional] 
**producedVariables** | **[String: String]** | A map of string keys to string values. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


