# BraidrunSdk::UpdateWebhookRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **secret_key** | **String** |  | [optional] |
| **api_key_id** | **String** |  | [optional] |
| **clear_api_key_id** | **Boolean** | Pass &#x60;true&#x60; to clear &#x60;apiKeyId&#x60; and switch to legacy HMAC auth. | [optional] |
| **enabled** | **Boolean** |  | [optional] |
| **allowed_source_ips** | **Array&lt;String&gt;** |  | [optional] |
| **variable_mapping** | **Hash&lt;String, String&gt;** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::UpdateWebhookRequest.new(
  name: null,
  description: null,
  secret_key: null,
  api_key_id: null,
  clear_api_key_id: null,
  enabled: null,
  allowed_source_ips: null,
  variable_mapping: null
)
```

