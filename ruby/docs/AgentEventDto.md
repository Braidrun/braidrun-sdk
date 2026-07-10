# BraidrunSdk::AgentEventDto

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **timestamp** | **Integer** |  |  |
| **type** | **String** |  |  |
| **category** | **String** |  |  |
| **sub_category** | **String** |  | [optional] |
| **summary** | **String** |  |  |
| **detail** | **String** |  | [optional] |
| **input_tokens** | **Integer** |  | [optional] |
| **output_tokens** | **Integer** |  | [optional] |
| **total_tokens** | **Integer** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::AgentEventDto.new(
  timestamp: null,
  type: null,
  category: null,
  sub_category: null,
  summary: null,
  detail: null,
  input_tokens: null,
  output_tokens: null,
  total_tokens: null
)
```

