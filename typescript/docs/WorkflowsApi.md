# WorkflowsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**executeWorkflow**](WorkflowsApi.md#executeworkflowoperation) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution |
| [**getWorkflow**](WorkflowsApi.md#getworkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition |
| [**listWorkflows**](WorkflowsApi.md#listworkflows) | **GET** /api/v1/workflows | List the caller\&#39;s workflows |



## executeWorkflow

> ExecutionResponse executeWorkflow(id, executeWorkflowRequest)

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (&#x60;202 Accepted&#x60;) with an execution id; poll &#x60;GET /api/v1/executions/{id}&#x60; for progress.  **Required scope:** &#x60;WORKFLOW_EXECUTE&#x60;. 

### Example

```ts
import {
  Configuration,
  WorkflowsApi,
} from 'braidrun-sdk';
import type { ExecuteWorkflowOperationRequest } from 'braidrun-sdk';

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
  const api = new WorkflowsApi(config);

  const body = {
    // string | The workflow id.
    id: id_example,
    // ExecuteWorkflowRequest (optional)
    executeWorkflowRequest: ...,
  } satisfies ExecuteWorkflowOperationRequest;

  try {
    const data = await api.executeWorkflow(body);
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
| **id** | `string` | The workflow id. | [Defaults to `undefined`] |
| **executeWorkflowRequest** | [ExecuteWorkflowRequest](ExecuteWorkflowRequest.md) |  | [Optional] |

### Return type

[**ExecutionResponse**](ExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Execution accepted and started. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **403** | The requested model is not available in the caller\&#39;s region.  |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getWorkflow

> WorkflowDto getWorkflow(id)

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

### Example

```ts
import {
  Configuration,
  WorkflowsApi,
} from 'braidrun-sdk';
import type { GetWorkflowRequest } from 'braidrun-sdk';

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
  const api = new WorkflowsApi(config);

  const body = {
    // string | The workflow id.
    id: id_example,
  } satisfies GetWorkflowRequest;

  try {
    const data = await api.getWorkflow(body);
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
| **id** | `string` | The workflow id. | [Defaults to `undefined`] |

### Return type

[**WorkflowDto**](WorkflowDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Workflow found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listWorkflows

> ListWorkflows200Response listWorkflows(page, size)

List the caller\&#39;s workflows

Returns every workflow visible to the API key\&#39;s owner.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a &#x60;WorkflowListEnvelope&#x60;   (&#x60;{ workflows, total }&#x60;). * With &#x60;page&#x60; and/or &#x60;size&#x60; the response is a page envelope   (&#x60;{ items, total, page, size }&#x60;).  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

### Example

```ts
import {
  Configuration,
  WorkflowsApi,
} from 'braidrun-sdk';
import type { ListWorkflowsRequest } from 'braidrun-sdk';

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
  const api = new WorkflowsApi(config);

  const body = {
    // number | 1-based page number. Omit for the un-paginated response. (optional)
    page: 56,
    // number | Page size. Omit for the un-paginated response. (optional)
    size: 56,
  } satisfies ListWorkflowsRequest;

  try {
    const data = await api.listWorkflows(body);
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

### Return type

[**ListWorkflows200Response**](ListWorkflows200Response.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Workflows listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

