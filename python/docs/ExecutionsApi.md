# braidrun_sdk.ExecutionsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancel_execution**](ExecutionsApi.md#cancel_execution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution
[**get_execution**](ExecutionsApi.md#get_execution) | **GET** /api/v1/executions/{id} | Get execution status
[**get_execution_result**](ExecutionsApi.md#get_execution_result) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution
[**list_executions**](ExecutionsApi.md#list_executions) | **GET** /api/v1/executions | List executions


# **cancel_execution**
> CancelExecutionResponse cancel_execution(id)

Cancel a running execution

Requests cancellation of a running execution. Returns `404` if the
execution does not exist or is already in a state that cannot be
cancelled.

**Required scope:** `EXECUTION_CANCEL`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.cancel_execution_response import CancelExecutionResponse
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.ExecutionsApi(api_client)
    id = 'id_example' # str | The execution id.

    try:
        # Cancel a running execution
        api_response = api_instance.cancel_execution(id)
        print("The response of ExecutionsApi->cancel_execution:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ExecutionsApi->cancel_execution: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| The execution id. | 

### Return type

[**CancelExecutionResponse**](CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Cancellation accepted. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_execution**
> ExecutionStatus get_execution(id)

Get execution status

Returns the current status of an execution, including per-step
progress.

**Required scope:** `EXECUTION_READ`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.execution_status import ExecutionStatus
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.ExecutionsApi(api_client)
    id = 'id_example' # str | The execution id.

    try:
        # Get execution status
        api_response = api_instance.get_execution(id)
        print("The response of ExecutionsApi->get_execution:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ExecutionsApi->get_execution: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| The execution id. | 

### Return type

[**ExecutionStatus**](ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Execution found. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_execution_result**
> ExecutionResult get_execution_result(id)

Get the final result of an execution

Returns the execution's step results and terminal status. Available
once the execution has produced results (typically after it reaches a
terminal state).

**Required scope:** `EXECUTION_READ`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.execution_result import ExecutionResult
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.ExecutionsApi(api_client)
    id = 'id_example' # str | The execution id.

    try:
        # Get the final result of an execution
        api_response = api_instance.get_execution_result(id)
        print("The response of ExecutionsApi->get_execution_result:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ExecutionsApi->get_execution_result: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| The execution id. | 

### Return type

[**ExecutionResult**](ExecutionResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Execution result found. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_executions**
> PaginatedExecutions list_executions(page=page, size=size, workflow_id=workflow_id, status=status)

List executions

Returns a page of executions owned by / accessible to the API key's
owner, most recent first.

**Required scope:** `EXECUTION_READ`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.execution_status_enum import ExecutionStatusEnum
from braidrun_sdk.models.paginated_executions import PaginatedExecutions
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.ExecutionsApi(api_client)
    page = 56 # int | 1-based page number. Omit for the un-paginated response. (optional)
    size = 56 # int | Page size. Omit for the un-paginated response. (optional)
    workflow_id = 'workflow_id_example' # str | Restrict the list to executions of this workflow. (optional)
    status = braidrun_sdk.ExecutionStatusEnum() # ExecutionStatusEnum | Restrict the list to executions with this status. (optional)

    try:
        # List executions
        api_response = api_instance.list_executions(page=page, size=size, workflow_id=workflow_id, status=status)
        print("The response of ExecutionsApi->list_executions:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ExecutionsApi->list_executions: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 
 **workflow_id** | **str**| Restrict the list to executions of this workflow. | [optional] 
 **status** | [**ExecutionStatusEnum**](.md)| Restrict the list to executions with this status. | [optional] 

### Return type

[**PaginatedExecutions**](PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Executions listed successfully. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

