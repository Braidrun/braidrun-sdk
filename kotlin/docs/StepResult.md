
# StepResult

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **stepName** | **kotlin.String** |  |  |
| **status** | **kotlin.String** |  |  |
| **startedAt** | **kotlin.Long** |  |  |
| **output** | **kotlin.String** |  |  [optional] |
| **error** | **kotlin.String** |  |  [optional] |
| **completedAt** | **kotlin.Long** |  |  [optional] |
| **duration** | **kotlin.Long** |  |  [optional] |
| **agentName** | **kotlin.String** |  |  [optional] |
| **retries** | **kotlin.Int** |  |  [optional] |
| **events** | [**kotlin.collections.List&lt;AgentEventDto&gt;**](AgentEventDto.md) |  |  [optional] |
| **stepType** | **kotlin.String** |  |  [optional] |
| **artifacts** | [**kotlin.collections.List&lt;ArtifactDto&gt;**](ArtifactDto.md) |  |  [optional] |
| **groupChatMessages** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Group-chat messages emitted by the step (opaque structure). |  [optional] |
| **iterationInfo** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | repeat_until iteration info (opaque structure). |  [optional] |
| **delegationRecords** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | agent_based delegation records (opaque structure). |  [optional] |
| **parentStepName** | **kotlin.String** |  |  [optional] |
| **subWorkflowName** | **kotlin.String** |  |  [optional] |
| **producedVariables** | **kotlin.collections.Map&lt;kotlin.String, kotlin.String&gt;** | A map of string keys to string values. |  [optional] |



