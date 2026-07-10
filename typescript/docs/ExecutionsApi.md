# ExecutionsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**cancelExecution**](ExecutionsApi.md#cancelexecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution |
| [**getExecution**](ExecutionsApi.md#getexecution) | **GET** /api/v1/executions/{id} | Get execution status |
| [**getExecutionResult**](ExecutionsApi.md#getexecutionresult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution |
| [**listExecutions**](ExecutionsApi.md#listexecutions) | **GET** /api/v1/executions | List executions |



## cancelExecution

> CancelExecutionResponse cancelExecution(id)

Cancel a running execution

Requests cancellation of a running execution. Returns &#x60;404&#x60; if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** &#x60;EXECUTION_CANCEL&#x60;. 

### Example

```ts
import {
  Configuration,
  ExecutionsApi,
} from 'braidrun-sdk';
import type { CancelExecutionRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ExecutionsApi(config);

  const body = {
    // string | The execution id.
    id: id_example,
  } satisfies CancelExecutionRequest;

  try {
    const data = await api.cancelExecution(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `string` | The execution id. | [Defaults to `undefined`] |

### Return type

[**CancelExecutionResponse**](CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Cancellation accepted. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getExecution

> ExecutionStatus getExecution(id)

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example

```ts
import {
  Configuration,
  ExecutionsApi,
} from 'braidrun-sdk';
import type { GetExecutionRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ExecutionsApi(config);

  const body = {
    // string | The execution id.
    id: id_example,
  } satisfies GetExecutionRequest;

  try {
    const data = await api.getExecution(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `string` | The execution id. | [Defaults to `undefined`] |

### Return type

[**ExecutionStatus**](ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Execution found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getExecutionResult

> ExecutionResult getExecutionResult(id)

Get the final result of an execution

Returns the execution\&#39;s step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example

```ts
import {
  Configuration,
  ExecutionsApi,
} from 'braidrun-sdk';
import type { GetExecutionResultRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ExecutionsApi(config);

  const body = {
    // string | The execution id.
    id: id_example,
  } satisfies GetExecutionResultRequest;

  try {
    const data = await api.getExecutionResult(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `string` | The execution id. | [Defaults to `undefined`] |

### Return type

[**ExecutionResult**](ExecutionResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Execution result found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listExecutions

> PaginatedExecutions listExecutions(page, size, workflowId, status)

List executions

Returns a page of executions owned by / accessible to the API key\&#39;s owner, most recent first.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example

```ts
import {
  Configuration,
  ExecutionsApi,
} from 'braidrun-sdk';
import type { ListExecutionsRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ExecutionsApi(config);

  const body = {
    // number | 1-based page number. Omit for the un-paginated response. (optional)
    page: 56,
    // number | Page size. Omit for the un-paginated response. (optional)
    size: 56,
    // string | Restrict the list to executions of this workflow. (optional)
    workflowId: workflowId_example,
    // ExecutionStatusEnum | Restrict the list to executions with this status. (optional)
    status: ...,
  } satisfies ListExecutionsRequest;

  try {
    const data = await api.listExecutions(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **page** | `number` | 1-based page number. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |
| **size** | `number` | Page size. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |
| **workflowId** | `string` | Restrict the list to executions of this workflow. | [Optional] [Defaults to `undefined`] |
| **status** | `ExecutionStatusEnum` | Restrict the list to executions with this status. | [Optional] [Defaults to `undefined`] [Enum: PENDING, RUNNING, COMPLETED, FAILED, CANCELLED, INTERRUPTED] |

### Return type

[**PaginatedExecutions**](PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Executions listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

