# ExecutionsApi

All URIs are relative to *https://braidrun.com*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**cancelExecution**](#cancelexecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution|
|[**getExecution**](#getexecution) | **GET** /api/v1/executions/{id} | Get execution status|
|[**getExecutionResult**](#getexecutionresult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution|
|[**listExecutions**](#listexecutions) | **GET** /api/v1/executions | List executions|

# **cancelExecution**
> CancelExecutionResponse cancelExecution()

Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`. 

### Example

```typescript
import {
    ExecutionsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ExecutionsApi(configuration);

let id: string; //The execution id. (default to undefined)

const { status, data } = await apiInstance.cancelExecution(
    id
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | The execution id. | defaults to undefined|


### Return type

**CancelExecutionResponse**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Cancellation accepted. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getExecution**
> ExecutionStatus getExecution()

Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`. 

### Example

```typescript
import {
    ExecutionsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ExecutionsApi(configuration);

let id: string; //The execution id. (default to undefined)

const { status, data } = await apiInstance.getExecution(
    id
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | The execution id. | defaults to undefined|


### Return type

**ExecutionStatus**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Execution found. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getExecutionResult**
> ExecutionResult getExecutionResult()

Returns the execution\'s step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`. 

### Example

```typescript
import {
    ExecutionsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ExecutionsApi(configuration);

let id: string; //The execution id. (default to undefined)

const { status, data } = await apiInstance.getExecutionResult(
    id
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | The execution id. | defaults to undefined|


### Return type

**ExecutionResult**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Execution result found. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutions**
> PaginatedExecutions listExecutions()

Returns a page of executions owned by / accessible to the API key\'s owner, most recent first.  **Required scope:** `EXECUTION_READ`. 

### Example

```typescript
import {
    ExecutionsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ExecutionsApi(configuration);

let page: number; //1-based page number. Omit for the un-paginated response. (optional) (default to undefined)
let size: number; //Page size. Omit for the un-paginated response. (optional) (default to undefined)
let workflowId: string; //Restrict the list to executions of this workflow. (optional) (default to undefined)
let status: ExecutionStatusEnum; //Restrict the list to executions with this status. (optional) (default to undefined)

const { status, data } = await apiInstance.listExecutions(
    page,
    size,
    workflowId,
    status
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **page** | [**number**] | 1-based page number. Omit for the un-paginated response. | (optional) defaults to undefined|
| **size** | [**number**] | Page size. Omit for the un-paginated response. | (optional) defaults to undefined|
| **workflowId** | [**string**] | Restrict the list to executions of this workflow. | (optional) defaults to undefined|
| **status** | **ExecutionStatusEnum** | Restrict the list to executions with this status. | (optional) defaults to undefined|


### Return type

**PaginatedExecutions**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Executions listed successfully. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

