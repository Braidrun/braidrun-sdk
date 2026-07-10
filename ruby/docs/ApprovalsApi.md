# BraidrunSdk::ApprovalsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**approve_approval**](ApprovalsApi.md#approve_approval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval |
| [**get_approval**](ApprovalsApi.md#get_approval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval |
| [**list_approvals**](ApprovalsApi.md#list_approvals) | **GET** /api/v1/approvals | List approvals |
| [**list_execution_approvals**](ApprovalsApi.md#list_execution_approvals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution |
| [**reject_approval**](ApprovalsApi.md#reject_approval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval |


## approve_approval

> <ApprovalRecord> approve_approval(approval_id, opts)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 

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

api_instance = BraidrunSdk::ApprovalsApi.new
approval_id = 'approval_id_example' # String | The approval id.
opts = {
  approval_decision_request: BraidrunSdk::ApprovalDecisionRequest.new # ApprovalDecisionRequest | 
}

begin
  # Approve an approval
  result = api_instance.approve_approval(approval_id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->approve_approval: #{e}"
end
```

#### Using the approve_approval_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovalRecord>, Integer, Hash)> approve_approval_with_http_info(approval_id, opts)

```ruby
begin
  # Approve an approval
  data, status_code, headers = api_instance.approve_approval_with_http_info(approval_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovalRecord>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->approve_approval_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **approval_id** | **String** | The approval id. |  |
| **approval_decision_request** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | [optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_approval

> <ApprovalRecord> get_approval(approval_id)

Get a single approval

Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 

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

api_instance = BraidrunSdk::ApprovalsApi.new
approval_id = 'approval_id_example' # String | The approval id.

begin
  # Get a single approval
  result = api_instance.get_approval(approval_id)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->get_approval: #{e}"
end
```

#### Using the get_approval_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovalRecord>, Integer, Hash)> get_approval_with_http_info(approval_id)

```ruby
begin
  # Get a single approval
  data, status_code, headers = api_instance.get_approval_with_http_info(approval_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovalRecord>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->get_approval_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **approval_id** | **String** | The approval id. |  |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_approvals

> <ApprovalListResponse> list_approvals(opts)

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 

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

api_instance = BraidrunSdk::ApprovalsApi.new
opts = {
  status: BraidrunSdk::ApprovalStatusEnum::PENDING, # ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`).
  page: 56, # Integer | 1-based page number. Omit for the un-paginated response.
  size: 56 # Integer | Page size. Omit for the un-paginated response.
}

begin
  # List approvals
  result = api_instance.list_approvals(opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->list_approvals: #{e}"
end
```

#### Using the list_approvals_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovalListResponse>, Integer, Hash)> list_approvals_with_http_info(opts)

```ruby
begin
  # List approvals
  data, status_code, headers = api_instance.list_approvals_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovalListResponse>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->list_approvals_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | [**ApprovalStatusEnum**](.md) | Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional] |
| **page** | **Integer** | 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer** | Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_execution_approvals

> <ApprovalListResponse> list_execution_approvals(execution_id, opts)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 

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

api_instance = BraidrunSdk::ApprovalsApi.new
execution_id = 'execution_id_example' # String | The execution whose approvals should be listed.
opts = {
  page: 56, # Integer | 1-based page number. Omit for the un-paginated response.
  size: 56 # Integer | Page size. Omit for the un-paginated response.
}

begin
  # List approvals for one execution
  result = api_instance.list_execution_approvals(execution_id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->list_execution_approvals: #{e}"
end
```

#### Using the list_execution_approvals_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovalListResponse>, Integer, Hash)> list_execution_approvals_with_http_info(execution_id, opts)

```ruby
begin
  # List approvals for one execution
  data, status_code, headers = api_instance.list_execution_approvals_with_http_info(execution_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovalListResponse>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->list_execution_approvals_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **execution_id** | **String** | The execution whose approvals should be listed. |  |
| **page** | **Integer** | 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer** | Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## reject_approval

> <ApprovalRecord> reject_approval(approval_id, opts)

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 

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

api_instance = BraidrunSdk::ApprovalsApi.new
approval_id = 'approval_id_example' # String | The approval id.
opts = {
  approval_decision_request: BraidrunSdk::ApprovalDecisionRequest.new # ApprovalDecisionRequest | 
}

begin
  # Reject an approval
  result = api_instance.reject_approval(approval_id, opts)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->reject_approval: #{e}"
end
```

#### Using the reject_approval_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovalRecord>, Integer, Hash)> reject_approval_with_http_info(approval_id, opts)

```ruby
begin
  # Reject an approval
  data, status_code, headers = api_instance.reject_approval_with_http_info(approval_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovalRecord>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ApprovalsApi->reject_approval_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **approval_id** | **String** | The approval id. |  |
| **approval_decision_request** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | [optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

