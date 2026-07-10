# BraidrunSdk::StepResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **step_name** | **String** |  |  |
| **status** | **String** |  |  |
| **output** | **String** |  | [optional] |
| **error** | **String** |  | [optional] |
| **started_at** | **Integer** |  |  |
| **completed_at** | **Integer** |  | [optional] |
| **duration** | **Integer** |  | [optional] |
| **agent_name** | **String** |  | [optional] |
| **retries** | **Integer** |  | [optional] |
| **events** | [**Array&lt;AgentEventDto&gt;**](AgentEventDto.md) |  | [optional] |
| **step_type** | **String** |  | [optional][default to &#39;normal&#39;] |
| **artifacts** | [**Array&lt;ArtifactDto&gt;**](ArtifactDto.md) |  | [optional] |
| **group_chat_messages** | **Array&lt;Hash&gt;** | Group-chat messages emitted by the step (opaque structure). | [optional] |
| **iteration_info** | **Hash&lt;String, Object&gt;** | repeat_until iteration info (opaque structure). | [optional] |
| **delegation_records** | **Array&lt;Hash&gt;** | agent_based delegation records (opaque structure). | [optional] |
| **parent_step_name** | **String** |  | [optional] |
| **sub_workflow_name** | **String** |  | [optional] |
| **produced_variables** | **Hash&lt;String, String&gt;** | A map of string keys to string values. | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::StepResult.new(
  step_name: null,
  status: null,
  output: null,
  error: null,
  started_at: null,
  completed_at: null,
  duration: null,
  agent_name: null,
  retries: null,
  events: null,
  step_type: null,
  artifacts: null,
  group_chat_messages: null,
  iteration_info: null,
  delegation_records: null,
  parent_step_name: null,
  sub_workflow_name: null,
  produced_variables: null
)
```

