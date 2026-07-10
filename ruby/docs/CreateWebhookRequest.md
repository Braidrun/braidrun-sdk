# BraidrunSdk::CreateWebhookRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **workflow_id** | **String** |  |  |
| **name** | **String** |  |  |
| **description** | **String** |  | [optional] |
| **secret_key** | **String** | Legacy HMAC secret. Prefer &#x60;apiKeyId&#x60;. | [optional] |
| **api_key_id** | **String** | Bind the webhook to this API key (preferred). | [optional] |
| **enabled** | **Boolean** |  | [optional] |
| **allowed_source_ips** | **Array&lt;String&gt;** |  | [optional] |
| **variable_mapping** | **Hash&lt;String, String&gt;** | A map of string keys to string values. | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::CreateWebhookRequest.new(
  workflow_id: null,
  name: null,
  description: null,
  secret_key: null,
  api_key_id: null,
  enabled: null,
  allowed_source_ips: null,
  variable_mapping: null
)
```

