# BraidrunSdk::ExecuteWorkflowRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **inputs** | **Hash&lt;String, String&gt;** | Input variables for the run, keyed by the workflow&#39;s variable names.  | [optional] |
| **enable_monitoring** | **Boolean** | Whether to record detailed monitoring events for the run. | [optional][default to true] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ExecuteWorkflowRequest.new(
  inputs: null,
  enable_monitoring: null
)
```

