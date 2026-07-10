# BraidrunSdk::WebhookRegistration

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **workflow_id** | **String** |  |  |
| **owner_id** | **String** |  |  |
| **name** | **String** |  |  |
| **description** | **String** |  | [optional] |
| **secret_key** | **String** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional] |
| **api_key_id** | **String** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  | [optional] |
| **enabled** | **Boolean** |  |  |
| **allowed_source_ips** | **Array&lt;String&gt;** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional] |
| **variable_mapping** | **Hash&lt;String, String&gt;** | Maps payload fields to workflow input variables. | [optional] |
| **created_at** | **Integer** |  | [optional] |
| **updated_at** | **Integer** |  | [optional] |
| **last_triggered_at** | **Integer** |  | [optional] |
| **trigger_count** | **Integer** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::WebhookRegistration.new(
  id: null,
  workflow_id: null,
  owner_id: null,
  name: null,
  description: null,
  secret_key: null,
  api_key_id: null,
  enabled: null,
  allowed_source_ips: null,
  variable_mapping: null,
  created_at: null,
  updated_at: null,
  last_triggered_at: null,
  trigger_count: null
)
```

