# BraidrunSdk::ExecutionsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_execution**](ExecutionsApi.md#cancel_execution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution |
| [**get_execution**](ExecutionsApi.md#get_execution) | **GET** /api/v1/executions/{id} | Get execution status |
| [**get_execution_result**](ExecutionsApi.md#get_execution_result) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution |
| [**list_executions**](ExecutionsApi.md#list_executions) | **GET** /api/v1/executions | List executions |


## cancel_execution

> <CancelExecutionResponse> cancel_execution(id)

Cancel a running execution

Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`. 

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

api_instance = BraidrunSdk::ExecutionsApi.new
id = 'id_example' # String | The execution id.

begin
  # Cancel a running execution
  result = api_instance.cancel_execution(id)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->cancel_execution: #{e}"
end
```

#### Using the cancel_execution_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CancelExecutionResponse>, Integer, Hash)> cancel_execution_with_http_info(id)

```ruby
begin
  # Cancel a running execution
  data, status_code, headers = api_instance.cancel_execution_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CancelExecutionResponse>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->cancel_execution_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The execution id. |  |

### Return type

[**CancelExecutionResponse**](CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_execution

> <ExecutionStatus> get_execution(id)

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`. 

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

api_instance = BraidrunSdk::ExecutionsApi.new
id = 'id_example' # String | The execution id.

begin
  # Get execution status
  result = api_instance.get_execution(id)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->get_execution: #{e}"
end
```

#### Using the get_execution_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExecutionStatus>, Integer, Hash)> get_execution_with_http_info(id)

```ruby
begin
  # Get execution status
  data, status_code, headers = api_instance.get_execution_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExecutionStatus>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->get_execution_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The execution id. |  |

### Return type

[**ExecutionStatus**](ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_execution_result

> <ExecutionResult> get_execution_result(id)

Get the final result of an execution

Returns the execution's step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`. 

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

api_instance = BraidrunSdk::ExecutionsApi.new
id = 'id_example' # String | The execution id.

begin
  # Get the final result of an execution
  result = api_instance.get_execution_result(id)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->get_execution_result: #{e}"
end
```

#### Using the get_execution_result_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExecutionResult>, Integer, Hash)> get_execution_result_with_http_info(id)

```ruby
begin
  # Get the final result of an execution
  data, status_code, headers = api_instance.get_execution_result_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExecutionResult>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->get_execution_result_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The execution id. |  |

### Return type

[**ExecutionResult**](ExecutionResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_executions

> <PaginatedExecutions> list_executions(opts)

List executions

Returns a page of executions owned by / accessible to the API key's owner, most recent first.  **Required scope:** `EXECUTION_READ`. 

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

api_instance = BraidrunSdk::ExecutionsApi.new
opts = {
  page: 56, # Integer | 1-based page number. Omit for the un-paginated response.
  size: 56, # Integer | Page size. Omit for the un-paginated response.
  workflow_id: 'workflow_id_example', # String | Restrict the list to executions of this workflow.
  status: BraidrunSdk::ExecutionStatusEnum::PENDING # ExecutionStatusEnum | Restrict the list to executions with this status.
}

begin
  # List executions
  result = api_instance.list_executions(opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->list_executions: #{e}"
end
```

#### Using the list_executions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PaginatedExecutions>, Integer, Hash)> list_executions_with_http_info(opts)

```ruby
begin
  # List executions
  data, status_code, headers = api_instance.list_executions_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PaginatedExecutions>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ExecutionsApi->list_executions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** | 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer** | Page size. Omit for the un-paginated response. | [optional] |
| **workflow_id** | **String** | Restrict the list to executions of this workflow. | [optional] |
| **status** | [**ExecutionStatusEnum**](.md) | Restrict the list to executions with this status. | [optional] |

### Return type

[**PaginatedExecutions**](PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

