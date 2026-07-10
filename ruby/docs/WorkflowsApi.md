# BraidrunSdk::WorkflowsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**execute_workflow**](WorkflowsApi.md#execute_workflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution |
| [**get_workflow**](WorkflowsApi.md#get_workflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition |
| [**list_workflows**](WorkflowsApi.md#list_workflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows |


## execute_workflow

> <ExecutionResponse> execute_workflow(id, opts)

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`. 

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

api_instance = BraidrunSdk::WorkflowsApi.new
id = 'id_example' # String | The workflow id.
opts = {
  execute_workflow_request: BraidrunSdk::ExecuteWorkflowRequest.new # ExecuteWorkflowRequest | 
}

begin
  # Start a workflow execution
  result = api_instance.execute_workflow(id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WorkflowsApi->execute_workflow: #{e}"
end
```

#### Using the execute_workflow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExecutionResponse>, Integer, Hash)> execute_workflow_with_http_info(id, opts)

```ruby
begin
  # Start a workflow execution
  data, status_code, headers = api_instance.execute_workflow_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExecutionResponse>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WorkflowsApi->execute_workflow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The workflow id. |  |
| **execute_workflow_request** | [**ExecuteWorkflowRequest**](ExecuteWorkflowRequest.md) |  | [optional] |

### Return type

[**ExecutionResponse**](ExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_workflow

> <WorkflowDto> get_workflow(id)

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`. 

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

api_instance = BraidrunSdk::WorkflowsApi.new
id = 'id_example' # String | The workflow id.

begin
  # Get a single workflow definition
  result = api_instance.get_workflow(id)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WorkflowsApi->get_workflow: #{e}"
end
```

#### Using the get_workflow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WorkflowDto>, Integer, Hash)> get_workflow_with_http_info(id)

```ruby
begin
  # Get a single workflow definition
  data, status_code, headers = api_instance.get_workflow_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WorkflowDto>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WorkflowsApi->get_workflow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The workflow id. |  |

### Return type

[**WorkflowDto**](WorkflowDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_workflows

> <ListWorkflows200Response> list_workflows(opts)

List the caller's workflows

Returns every workflow visible to the API key's owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`. 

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

api_instance = BraidrunSdk::WorkflowsApi.new
opts = {
  page: 56, # Integer | 1-based page number. Omit for the un-paginated response.
  size: 56 # Integer | Page size. Omit for the un-paginated response.
}

begin
  # List the caller's workflows
  result = api_instance.list_workflows(opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WorkflowsApi->list_workflows: #{e}"
end
```

#### Using the list_workflows_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWorkflows200Response>, Integer, Hash)> list_workflows_with_http_info(opts)

```ruby
begin
  # List the caller's workflows
  data, status_code, headers = api_instance.list_workflows_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWorkflows200Response>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling WorkflowsApi->list_workflows_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** | 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer** | Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ListWorkflows200Response**](ListWorkflows200Response.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

