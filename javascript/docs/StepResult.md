# BraidrunSdk.StepResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**stepName** | **String** |  | 
**status** | **String** |  | 
**output** | **String** |  | [optional] 
**error** | **String** |  | [optional] 
**startedAt** | **Number** |  | 
**completedAt** | **Number** |  | [optional] 
**duration** | **Number** |  | [optional] 
**agentName** | **String** |  | [optional] 
**retries** | **Number** |  | [optional] 
**events** | [**[AgentEventDto]**](AgentEventDto.md) |  | [optional] 
**stepType** | **String** |  | [optional] [default to &#39;normal&#39;]
**artifacts** | [**[ArtifactDto]**](ArtifactDto.md) |  | [optional] 
**groupChatMessages** | **[Object]** | Group-chat messages emitted by the step (opaque structure). | [optional] 
**iterationInfo** | **{String: Object}** | repeat_until iteration info (opaque structure). | [optional] 
**delegationRecords** | **[Object]** | agent_based delegation records (opaque structure). | [optional] 
**parentStepName** | **String** |  | [optional] 
**subWorkflowName** | **String** |  | [optional] 
**producedVariables** | **{String: String}** | A map of string keys to string values. | [optional] 


