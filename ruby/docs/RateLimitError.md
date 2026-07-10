# BraidrunSdk::RateLimitError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **error** | **String** |  |  |
| **window** | **String** | The rate-limit window (e.g. &#x60;1m&#x60;). | [optional] |
| **limit** | **Integer** | The request limit for the window. | [optional] |
| **retry_after_seconds** | **Integer** | Seconds to wait before retrying. | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::RateLimitError.new(
  error: Rate limit exceeded,
  window: null,
  limit: null,
  retry_after_seconds: null
)
```

