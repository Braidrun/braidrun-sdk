# BraidrunSdk::WebhookStatsRecentEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **created_at** | **Integer** |  |  |
| **outcome** | **String** |  |  |
| **status_code** | **Integer** |  | [optional] |
| **message** | **String** |  | [optional] |
| **failure_reason** | **String** |  | [optional] |
| **execution_id** | **String** |  | [optional] |
| **duration_ms** | **Integer** |  | [optional] |
| **payload_bytes** | **Integer** |  | [optional] |
| **client_ip** | **String** |  | [optional] |
| **user_agent** | **String** |  | [optional] |
| **request_id** | **String** |  | [optional] |
| **event_type** | **String** |  | [optional] |
| **auth_mode** | **String** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::WebhookStatsRecentEvent.new(
  id: null,
  created_at: null,
  outcome: null,
  status_code: null,
  message: null,
  failure_reason: null,
  execution_id: null,
  duration_ms: null,
  payload_bytes: null,
  client_ip: null,
  user_agent: null,
  request_id: null,
  event_type: null,
  auth_mode: null
)
```

