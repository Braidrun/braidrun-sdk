# BraidrunSdk::ExecutionExternalMessageSummaryDto

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **count** | **Integer** |  | [optional] |
| **services** | **Array&lt;String&gt;** |  | [optional] |
| **latest_service** | **String** |  | [optional] |
| **latest_direction** | **String** |  | [optional] |
| **latest_content** | **String** |  | [optional] |
| **latest_at** | **Integer** |  | [optional] |
| **latest_step_name** | **String** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ExecutionExternalMessageSummaryDto.new(
  count: null,
  services: null,
  latest_service: null,
  latest_direction: null,
  latest_content: null,
  latest_at: null,
  latest_step_name: null
)
```

