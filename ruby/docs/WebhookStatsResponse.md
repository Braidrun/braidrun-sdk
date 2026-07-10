# BraidrunSdk::WebhookStatsResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **range** | **String** | The reported window key (e.g. &#x60;7d&#x60;). |  |
| **granularity** | **String** | The bucket size (e.g. &#x60;day&#x60;). |  |
| **from** | **Integer** |  |  |
| **to** | **Integer** |  |  |
| **total** | **Integer** |  |  |
| **succeeded** | **Integer** |  |  |
| **failed** | **Integer** |  |  |
| **success_rate** | **Float** |  |  |
| **failure_rate** | **Float** |  |  |
| **lifetime_total** | **Integer** |  |  |
| **last_triggered_at** | **Integer** |  | [optional] |
| **avg_duration_ms** | **Float** |  | [optional] |
| **p95_duration_ms** | **Integer** |  | [optional] |
| **avg_payload_bytes** | **Float** |  | [optional] |
| **peak_bucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] |
| **points** | [**Array&lt;WebhookStatsPoint&gt;**](WebhookStatsPoint.md) |  |  |
| **failures_by_reason** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] |
| **status_codes** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] |
| **auth_modes** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] |
| **top_client_ips** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] |
| **top_user_agents** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] |
| **recent_events** | [**Array&lt;WebhookStatsRecentEvent&gt;**](WebhookStatsRecentEvent.md) |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::WebhookStatsResponse.new(
  range: null,
  granularity: null,
  from: null,
  to: null,
  total: null,
  succeeded: null,
  failed: null,
  success_rate: null,
  failure_rate: null,
  lifetime_total: null,
  last_triggered_at: null,
  avg_duration_ms: null,
  p95_duration_ms: null,
  avg_payload_bytes: null,
  peak_bucket: null,
  points: null,
  failures_by_reason: null,
  status_codes: null,
  auth_modes: null,
  top_client_ips: null,
  top_user_agents: null,
  recent_events: null
)
```

