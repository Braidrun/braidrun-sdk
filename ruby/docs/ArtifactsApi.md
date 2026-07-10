# BraidrunSdk::ArtifactsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_execution_artifact**](ArtifactsApi.md#get_execution_artifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact&#39;s metadata |
| [**list_execution_artifacts**](ArtifactsApi.md#list_execution_artifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution |


## get_execution_artifact

> <ArtifactDto> get_execution_artifact(id, aid)

Get a single artifact's metadata

Returns metadata for one artifact.  **Required scope:** `ARTIFACT_READ`. 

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

api_instance = BraidrunSdk::ArtifactsApi.new
id = 'id_example' # String | The execution id.
aid = 'aid_example' # String | The artifact id.

begin
  # Get a single artifact's metadata
  result = api_instance.get_execution_artifact(id, aid)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ArtifactsApi->get_execution_artifact: #{e}"
end
```

#### Using the get_execution_artifact_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ArtifactDto>, Integer, Hash)> get_execution_artifact_with_http_info(id, aid)

```ruby
begin
  # Get a single artifact's metadata
  data, status_code, headers = api_instance.get_execution_artifact_with_http_info(id, aid)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ArtifactDto>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ArtifactsApi->get_execution_artifact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The execution id. |  |
| **aid** | **String** | The artifact id. |  |

### Return type

[**ArtifactDto**](ArtifactDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_execution_artifacts

> <ArtifactListEnvelope> list_execution_artifacts(id)

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the `downloadUrl` on each artifact to fetch its content.  **Required scope:** `ARTIFACT_READ`. 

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

api_instance = BraidrunSdk::ArtifactsApi.new
id = 'id_example' # String | The execution id.

begin
  # List artifacts produced by an execution
  result = api_instance.list_execution_artifacts(id)
  p result
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ArtifactsApi->list_execution_artifacts: #{e}"
end
```

#### Using the list_execution_artifacts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ArtifactListEnvelope>, Integer, Hash)> list_execution_artifacts_with_http_info(id)

```ruby
begin
  # List artifacts produced by an execution
  data, status_code, headers = api_instance.list_execution_artifacts_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ArtifactListEnvelope>
rescue BraidrunSdk::ApiError => e
  puts "Error when calling ArtifactsApi->list_execution_artifacts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The execution id. |  |

### Return type

[**ArtifactListEnvelope**](ArtifactListEnvelope.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

