# BraidrunSdk::ExecutionResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **execution_id** | **String** |  |  |
| **status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  |  |
| **workflow_id** | **String** |  |  |
| **step_results** | [**Hash&lt;String, StepResult&gt;**](StepResult.md) |  | [optional] |
| **started_at** | **Integer** |  |  |
| **completed_at** | **Integer** |  | [optional] |
| **duration** | **Integer** | Total run duration in milliseconds. | [optional] |
| **error** | **String** |  | [optional] |
| **recovered_failure_steps** | **Array&lt;String&gt;** |  | [optional] |
| **debug_state** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ExecutionResult.new(
  execution_id: null,
  status: null,
  workflow_id: null,
  step_results: null,
  started_at: null,
  completed_at: null,
  duration: null,
  error: null,
  recovered_failure_steps: null,
  debug_state: null
)
```

