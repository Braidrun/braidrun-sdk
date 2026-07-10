# BraidrunSdk::WebhookManagementApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_webhook**](WebhookManagementApi.md#create_webhook) | **POST** /api/webhooks | Create a webhook |
| [**delete_webhook**](WebhookManagementApi.md#delete_webhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook |
| [**get_webhook**](WebhookManagementApi.md#get_webhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id |
| [**get_webhook_stats**](WebhookManagementApi.md#get_webhook_stats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook |
| [**list_webhooks**](WebhookManagementApi.md#list_webhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks |
| [**list_workflow_webhooks**](WebhookManagementApi.md#list_workflow_webhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks |
| [**update_webhook**](WebhookManagementApi.md#update_webhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook |


## create_webhook

> <WebhookRegistration> create_webhook(create_webhook_request)

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure Bearer authorization: SessionAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = BraidrunSdk::WebhookManagementApi.new
create_webhook_request = BraidrunSdk::CreateWebhookRequest.new({workflow_id: 'workflow_id_example', name: 'name_example'}) # CreateWebhookRequest | 

begin
  # Create a webhook
  result = api_instance.create_webhook(create_webhook_request)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->create_webhook: #{e}"
end
```

#### Using the create_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookRegistration>, Integer, Hash)> create_webhook_with_http_info(create_webhook_request)

```ruby
begin
  # Create a webhook
  data, status_code, headers = api_instance.create_webhook_with_http_info(create_webhook_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookRegistration>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->create_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_webhook_request** | [**CreateWebhookRequest**](CreateWebhookRequest.md) |  |  |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_webhook

> delete_webhook(webhook_id)

Delete a webhook

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure Bearer authorization: SessionAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = BraidrunSdk::WebhookManagementApi.new
webhook_id = 'webhook_id_example' # String | The webhook id.

begin
  # Delete a webhook
  api_instance.delete_webhook(webhook_id)
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->delete_webhook: #{e}"
end
```

#### Using the delete_webhook_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_webhook_with_http_info(webhook_id)

```ruby
begin
  # Delete a webhook
  data, status_code, headers = api_instance.delete_webhook_with_http_info(webhook_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->delete_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | The webhook id. |  |

### Return type

nil (empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webhook

> <WebhookRegistration> get_webhook(webhook_id)

Get a webhook by id

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure Bearer authorization: SessionAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = BraidrunSdk::WebhookManagementApi.new
webhook_id = 'webhook_id_example' # String | The webhook id.

begin
  # Get a webhook by id
  result = api_instance.get_webhook(webhook_id)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->get_webhook: #{e}"
end
```

#### Using the get_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookRegistration>, Integer, Hash)> get_webhook_with_http_info(webhook_id)

```ruby
begin
  # Get a webhook by id
  data, status_code, headers = api_instance.get_webhook_with_http_info(webhook_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookRegistration>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->get_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | The webhook id. |  |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webhook_stats

> <WebhookStatsResponse> get_webhook_stats(webhook_id, opts)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure Bearer authorization: SessionAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = BraidrunSdk::WebhookManagementApi.new
webhook_id = 'webhook_id_example' # String | The webhook id.
opts = {
  range: '24h', # String | Time window to report over. Defaults to `7d`.
  granularity: 'hour' # String | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise. 
}

begin
  # Get delivery statistics for a webhook
  result = api_instance.get_webhook_stats(webhook_id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->get_webhook_stats: #{e}"
end
```

#### Using the get_webhook_stats_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookStatsResponse>, Integer, Hash)> get_webhook_stats_with_http_info(webhook_id, opts)

```ruby
begin
  # Get delivery statistics for a webhook
  data, status_code, headers = api_instance.get_webhook_stats_with_http_info(webhook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookStatsResponse>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->get_webhook_stats_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | The webhook id. |  |
| **range** | **String** | Time window to report over. Defaults to &#x60;7d&#x60;. | [optional][default to &#39;7d&#39;] |
| **granularity** | **String** | Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [optional] |

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_webhooks

> <ListWebhooks200Response> list_webhooks(opts)

List the caller's webhooks

Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure Bearer authorization: SessionAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = BraidrunSdk::WebhookManagementApi.new
opts = {
  page: 56, # Integer | 1-based page number. Omit for the un-paginated response.
  size: 56 # Integer | Page size. Omit for the un-paginated response.
}

begin
  # List the caller's webhooks
  result = api_instance.list_webhooks(opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->list_webhooks: #{e}"
end
```

#### Using the list_webhooks_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWebhooks200Response>, Integer, Hash)> list_webhooks_with_http_info(opts)

```ruby
begin
  # List the caller's webhooks
  data, status_code, headers = api_instance.list_webhooks_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWebhooks200Response>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->list_webhooks_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** | 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer** | Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_workflow_webhooks

> <ListWebhooks200Response> list_workflow_webhooks(workflow_id, opts)

List a workflow's webhooks

Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure Bearer authorization: SessionAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = BraidrunSdk::WebhookManagementApi.new
workflow_id = 'workflow_id_example' # String | The workflow id.
opts = {
  page: 56, # Integer | 1-based page number. Omit for the un-paginated response.
  size: 56 # Integer | Page size. Omit for the un-paginated response.
}

begin
  # List a workflow's webhooks
  result = api_instance.list_workflow_webhooks(workflow_id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->list_workflow_webhooks: #{e}"
end
```

#### Using the list_workflow_webhooks_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWebhooks200Response>, Integer, Hash)> list_workflow_webhooks_with_http_info(workflow_id, opts)

```ruby
begin
  # List a workflow's webhooks
  data, status_code, headers = api_instance.list_workflow_webhooks_with_http_info(workflow_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWebhooks200Response>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->list_workflow_webhooks_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **workflow_id** | **String** | The workflow id. |  |
| **page** | **Integer** | 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer** | Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_webhook

> <WebhookRegistration> update_webhook(webhook_id, update_webhook_request)

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 

### Examples

```ruby
require 'time'
require 'braidrun_sdk'
# setup authorization
BraidrunSdk.configure do |config|
  # Configure Bearer authorization: SessionAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = BraidrunSdk::WebhookManagementApi.new
webhook_id = 'webhook_id_example' # String | The webhook id.
update_webhook_request = BraidrunSdk::UpdateWebhookRequest.new # UpdateWebhookRequest | 

begin
  # Update a webhook
  result = api_instance.update_webhook(webhook_id, update_webhook_request)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->update_webhook: #{e}"
end
```

#### Using the update_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookRegistration>, Integer, Hash)> update_webhook_with_http_info(webhook_id, update_webhook_request)

```ruby
begin
  # Update a webhook
  data, status_code, headers = api_instance.update_webhook_with_http_info(webhook_id, update_webhook_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookRegistration>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WebhookManagementApi->update_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | The webhook id. |  |
| **update_webhook_request** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md) |  |  |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

