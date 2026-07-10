# BraidrunSdk::ExecutionStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **execution_id** | **String** |  |  |
| **status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  |  |
| **workflow_id** | **String** |  |  |
| **current_step** | **String** |  | [optional] |
| **completed_steps** | **Integer** |  | [optional] |
| **total_steps** | **Integer** |  | [optional] |
| **progress** | **Float** | Fraction complete, 0.0–1.0. | [optional] |
| **started_at** | **Integer** |  |  |
| **completed_at** | **Integer** |  | [optional] |
| **error** | **String** |  | [optional] |
| **step_results** | [**Hash&lt;String, StepResult&gt;**](StepResult.md) | Per-step results keyed by step name. | [optional] |
| **recovered_failure_steps** | **Array&lt;String&gt;** |  | [optional] |
| **debug_state** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **auto_resume_attempt_count** | **Integer** |  | [optional] |
| **executing_on_node** | **String** |  | [optional] |
| **last_heartbeat_at** | **Integer** |  | [optional] |
| **owner_id** | **String** |  | [optional] |
| **external_messages** | [**ExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ExecutionStatus.new(
  execution_id: null,
  status: null,
  workflow_id: null,
  current_step: null,
  completed_steps: null,
  total_steps: null,
  progress: null,
  started_at: null,
  completed_at: null,
  error: null,
  step_results: null,
  recovered_failure_steps: null,
  debug_state: null,
  auto_resume_attempt_count: null,
  executing_on_node: null,
  last_heartbeat_at: null,
  owner_id: null,
  external_messages: null
)
```

