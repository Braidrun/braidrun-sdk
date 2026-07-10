# Braidrun.Sdk.Api.ExecutionsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**CancelExecution**](ExecutionsApi.md#cancelexecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution |
| [**GetExecution**](ExecutionsApi.md#getexecution) | **GET** /api/v1/executions/{id} | Get execution status |
| [**GetExecutionResult**](ExecutionsApi.md#getexecutionresult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution |
| [**ListExecutions**](ExecutionsApi.md#listexecutions) | **GET** /api/v1/executions | List executions |

<a id="cancelexecution"></a>
# **CancelExecution**
> CancelExecutionResponse CancelExecution (string id)

Cancel a running execution

Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The execution id. |  |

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
| **200** | Cancellation accepted. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="getexecution"></a>
# **GetExecution**
> ExecutionStatus GetExecution (string id)

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The execution id. |  |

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
| **200** | Execution found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="getexecutionresult"></a>
# **GetExecutionResult**
> ExecutionResult GetExecutionResult (string id)

Get the final result of an execution

Returns the execution's step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The execution id. |  |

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
| **200** | Execution result found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="listexecutions"></a>
# **ListExecutions**
> PaginatedExecutions ListExecutions (int page = null, int size = null, string workflowId = null, ExecutionStatusEnum status = null)

List executions

Returns a page of executions owned by / accessible to the API key's owner, most recent first.  **Required scope:** `EXECUTION_READ`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **page** | **int** | 1-based page number. Omit for the un-paginated response. | [optional]  |
| **size** | **int** | Page size. Omit for the un-paginated response. | [optional]  |
| **workflowId** | **string** | Restrict the list to executions of this workflow. | [optional]  |
| **status** | **ExecutionStatusEnum** | Restrict the list to executions with this status. | [optional]  |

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
| **200** | Executions listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

