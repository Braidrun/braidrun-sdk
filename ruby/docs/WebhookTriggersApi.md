# BraidrunSdk::WebhookTriggersApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**respond_to_approval_via_link**](WebhookTriggersApi.md#respond_to_approval_via_link) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML) |
| [**respond_to_approval_via_webhook**](WebhookTriggersApi.md#respond_to_approval_via_webhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook |
| [**trigger_webhook**](WebhookTriggersApi.md#trigger_webhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook |
| [**trigger_webhook_legacy**](WebhookTriggersApi.md#trigger_webhook_legacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL) |


## respond_to_approval_via_link

> String respond_to_approval_via_link(approval_id, decision, opts)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure API key authorization: ApiKeyHeader
  config.api_key['X-API-Key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-API-Key'] = 'Bearer'

  # Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure API key authorization: ApiKeyQuery
  config.api_key['api_key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['api_key'] = 'Bearer'
end

api_instance = BraidrunSdk::WebhookTriggersApi.new
approval_id = 'approval_id_example' # String | The approval id.
decision = 'approve' # String | The decision to record.
opts = {
  confirm: '1', # String | Set to `1` to actually record the decision.
  comment: 'comment_example' # String | Optional comment to attach to the decision.
}

begin
  # Approve or reject an approval via a one-click link (returns HTML)
  result = api_instance.respond_to_approval_via_link(approval_id, decision, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->respond_to_approval_via_link: #{e}"
end
```

#### Using the respond_to_approval_via_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> respond_to_approval_via_link_with_http_info(approval_id, decision, opts)

```ruby
begin
  # Approve or reject an approval via a one-click link (returns HTML)
  data, status_code, headers = api_instance.respond_to_approval_via_link_with_http_info(approval_id, decision, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->respond_to_approval_via_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **approval_id** | **String** | The approval id. |  |
| **decision** | **String** | The decision to record. |  |
| **confirm** | **String** | Set to &#x60;1&#x60; to actually record the decision. | [optional] |
| **comment** | **String** | Optional comment to attach to the decision. | [optional] |

### Return type

**String**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/html


## respond_to_approval_via_webhook

> <ApprovalWebhookResult> respond_to_approval_via_webhook(approval_webhook_request)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure API key authorization: ApiKeyHeader
  config.api_key['X-API-Key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-API-Key'] = 'Bearer'

  # Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure API key authorization: ApiKeyQuery
  config.api_key['api_key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['api_key'] = 'Bearer'
end

api_instance = BraidrunSdk::WebhookTriggersApi.new
approval_webhook_request = BraidrunSdk::ApprovalWebhookRequest.new({approval_id: 'approval_id_example', decision: 'approve'}) # ApprovalWebhookRequest | 

begin
  # Approve or reject an approval via webhook
  result = api_instance.respond_to_approval_via_webhook(approval_webhook_request)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->respond_to_approval_via_webhook: #{e}"
end
```

#### Using the respond_to_approval_via_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovalWebhookResult>, Integer, Hash)> respond_to_approval_via_webhook_with_http_info(approval_webhook_request)

```ruby
begin
  # Approve or reject an approval via webhook
  data, status_code, headers = api_instance.respond_to_approval_via_webhook_with_http_info(approval_webhook_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovalWebhookResult>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->respond_to_approval_via_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **approval_webhook_request** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md) |  |  |

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## trigger_webhook

> <WebhookTriggerResponse> trigger_webhook(webhook_id, opts)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure API key authorization: ApiKeyHeader
  config.api_key['X-API-Key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-API-Key'] = 'Bearer'

  # Configure API key authorization: WebhookSignature
  config.api_key['X-Webhook-Signature'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Webhook-Signature'] = 'Bearer'

  # Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure API key authorization: ApiKeyQuery
  config.api_key['api_key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['api_key'] = 'Bearer'
end

api_instance = BraidrunSdk::WebhookTriggersApi.new
webhook_id = 'webhook_id_example' # String | The webhook id.
opts = {
  request_body: { key: 3.56} # Hash<String, Object> | 
}

begin
  # Trigger a workflow via its webhook
  result = api_instance.trigger_webhook(webhook_id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->trigger_webhook: #{e}"
end
```

#### Using the trigger_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookTriggerResponse>, Integer, Hash)> trigger_webhook_with_http_info(webhook_id, opts)

```ruby
begin
  # Trigger a workflow via its webhook
  data, status_code, headers = api_instance.trigger_webhook_with_http_info(webhook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookTriggerResponse>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->trigger_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | The webhook id. |  |
| **request_body** | [**Hash&lt;String, Object&gt;**](Object.md) |  | [optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## trigger_webhook_legacy

> <WebhookTriggerResponse> trigger_webhook_legacy(webhook_id, opts)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure API key authorization: ApiKeyHeader
  config.api_key['X-API-Key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-API-Key'] = 'Bearer'

  # Configure API key authorization: WebhookSignature
  config.api_key['X-Webhook-Signature'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Webhook-Signature'] = 'Bearer'

  # Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure API key authorization: ApiKeyQuery
  config.api_key['api_key'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['api_key'] = 'Bearer'
end

api_instance = BraidrunSdk::WebhookTriggersApi.new
webhook_id = 'webhook_id_example' # String | The webhook id.
opts = {
  request_body: { key: 3.56} # Hash<String, Object> | 
}

begin
  # Trigger a workflow via its webhook (legacy URL)
  result = api_instance.trigger_webhook_legacy(webhook_id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->trigger_webhook_legacy: #{e}"
end
```

#### Using the trigger_webhook_legacy_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookTriggerResponse>, Integer, Hash)> trigger_webhook_legacy_with_http_info(webhook_id, opts)

```ruby
begin
  # Trigger a workflow via its webhook (legacy URL)
  data, status_code, headers = api_instance.trigger_webhook_legacy_with_http_info(webhook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookTriggerResponse>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookTriggersApi->trigger_webhook_legacy_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | The webhook id. |  |
| **request_body** | [**Hash&lt;String, Object&gt;**](Object.md) |  | [optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

