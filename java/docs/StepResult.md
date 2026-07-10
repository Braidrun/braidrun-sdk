

# StepResult

Result of a single workflow step.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**stepName** | **String** |  |  |
|**status** | **String** |  |  |
|**output** | **String** |  |  [optional] |
|**error** | **String** |  |  [optional] |
|**startedAt** | **Long** |  |  |
|**completedAt** | **Long** |  |  [optional] |
|**duration** | **Long** |  |  [optional] |
|**agentName** | **String** |  |  [optional] |
|**retries** | **Integer** |  |  [optional] |
|**events** | [**List&lt;AgentEventDto&gt;**](AgentEventDto.md) |  |  [optional] |
|**stepType** | **String** |  |  [optional] |
|**artifacts** | [**List&lt;ArtifactDto&gt;**](ArtifactDto.md) |  |  [optional] |
|**groupChatMessages** | **List&lt;Map&lt;String, Object&gt;&gt;** | Group-chat messages emitted by the step (opaque structure). |  [optional] |
|**iterationInfo** | **Map&lt;String, Object&gt;** | repeat_until iteration info (opaque structure). |  [optional] |
|**delegationRecords** | **List&lt;Map&lt;String, Object&gt;&gt;** | agent_based delegation records (opaque structure). |  [optional] |
|**parentStepName** | **String** |  |  [optional] |
|**subWorkflowName** | **String** |  |  [optional] |
|**producedVariables** | **Map&lt;String, String&gt;** | A map of string keys to string values. |  [optional] |



