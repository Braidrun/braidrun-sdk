# braidrun_sdk.WorkflowsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**execute_workflow**](WorkflowsApi.md#execute_workflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution
[**get_workflow**](WorkflowsApi.md#get_workflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition
[**list_workflows**](WorkflowsApi.md#list_workflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows


# **execute_workflow**
> ExecutionResponse execute_workflow(id, execute_workflow_request=execute_workflow_request)

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is
returned immediately (`202 Accepted`) with an execution id; poll
`GET /api/v1/executions/{id}` for progress.

**Required scope:** `WORKFLOW_EXECUTE`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.execute_workflow_request import ExecuteWorkflowRequest
from braidrun_sdk.models.execution_response import ExecutionResponse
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
    api_instance = braidrun_sdk.WorkflowsApi(api_client)
    id = 'id_example' # str | The workflow id.
    execute_workflow_request = braidrun_sdk.ExecuteWorkflowRequest() # ExecuteWorkflowRequest |  (optional)

    try:
        # Start a workflow execution
        api_response = api_instance.execute_workflow(id, execute_workflow_request=execute_workflow_request)
        print("The response of WorkflowsApi->execute_workflow:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WorkflowsApi->execute_workflow: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| The workflow id. | 
 **execute_workflow_request** | [**ExecuteWorkflowRequest**](ExecuteWorkflowRequest.md)|  | [optional] 

### Return type

[**ExecutionResponse**](ExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**202** | Execution accepted and started. |  -  |
**400** | The request was malformed or failed validation. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**403** | The requested model is not available in the caller&#39;s region.  |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_workflow**
> WorkflowDto get_workflow(id)

Get a single workflow definition

Returns the full workflow definition, including its module contract
(declared inputs/outputs) when the workflow is published as a module.

**Required scope:** `WORKFLOW_READ`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.workflow_dto import WorkflowDto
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
    api_instance = braidrun_sdk.WorkflowsApi(api_client)
    id = 'id_example' # str | The workflow id.

    try:
        # Get a single workflow definition
        api_response = api_instance.get_workflow(id)
        print("The response of WorkflowsApi->get_workflow:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WorkflowsApi->get_workflow: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| The workflow id. | 

### Return type

[**WorkflowDto**](WorkflowDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Workflow found. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_workflows**
> ListWorkflows200Response list_workflows(page=page, size=size)

List the caller's workflows

Returns every workflow visible to the API key's owner.

* Without `page`/`size` the response is a `WorkflowListEnvelope`
  (`{ workflows, total }`).
* With `page` and/or `size` the response is a page envelope
  (`{ items, total, page, size }`).

**Required scope:** `WORKFLOW_READ`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.list_workflows200_response import ListWorkflows200Response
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
    api_instance = braidrun_sdk.WorkflowsApi(api_client)
    page = 56 # int | 1-based page number. Omit for the un-paginated response. (optional)
    size = 56 # int | Page size. Omit for the un-paginated response. (optional)

    try:
        # List the caller's workflows
        api_response = api_instance.list_workflows(page=page, size=size)
        print("The response of WorkflowsApi->list_workflows:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WorkflowsApi->list_workflows: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWorkflows200Response**](ListWorkflows200Response.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Workflows listed successfully. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

