# Braidrun.Sdk.Model.StepResult
Result of a single workflow step.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**StepName** | **string** |  | 
**Status** | **string** |  | 
**StartedAt** | **long** |  | 
**Output** | **string** |  | [optional] 
**Error** | **string** |  | [optional] 
**CompletedAt** | **long** |  | [optional] 
**Duration** | **long** |  | [optional] 
**AgentName** | **string** |  | [optional] 
**Retries** | **int** |  | [optional] 
**Events** | [**List&lt;AgentEventDto&gt;**](AgentEventDto.md) |  | [optional] 
**StepType** | **string** |  | [optional] [default to "normal"]
**Artifacts** | [**List&lt;ArtifactDto&gt;**](ArtifactDto.md) |  | [optional] 
**GroupChatMessages** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | Group-chat messages emitted by the step (opaque structure). | [optional] 
**IterationInfo** | **Dictionary&lt;string, Object&gt;** | repeat_until iteration info (opaque structure). | [optional] 
**DelegationRecords** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | agent_based delegation records (opaque structure). | [optional] 
**ParentStepName** | **string** |  | [optional] 
**SubWorkflowName** | **string** |  | [optional] 
**ProducedVariables** | **Dictionary&lt;string, string&gt;** | A map of string keys to string values. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

