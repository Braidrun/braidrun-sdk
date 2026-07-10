# WorkflowsApi

All URIs are relative to *https://braidrun.com*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**executeWorkflow**](#executeworkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution|
|[**getWorkflow**](#getworkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition|
|[**listWorkflows**](#listworkflows) | **GET** /api/v1/workflows | List the caller\&#39;s workflows|

# **executeWorkflow**
> ExecutionResponse executeWorkflow()

Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`. 

### Example

```typescript
import {
    WorkflowsApi,
    Configuration,
    ExecuteWorkflowRequest
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WorkflowsApi(configuration);

let id: string; //The workflow id. (default to undefined)
let executeWorkflowRequest: ExecuteWorkflowRequest; // (optional)

const { status, data } = await apiInstance.executeWorkflow(
    id,
    executeWorkflowRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **executeWorkflowRequest** | **ExecuteWorkflowRequest**|  | |
| **id** | [**string**] | The workflow id. | defaults to undefined|


### Return type

**ExecutionResponse**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**202** | Execution accepted and started. |  -  |
|**400** | The request was malformed or failed validation. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**403** | The requested model is not available in the caller\&#39;s region.  |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWorkflow**
> WorkflowDto getWorkflow()

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`. 

### Example

```typescript
import {
    WorkflowsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WorkflowsApi(configuration);

let id: string; //The workflow id. (default to undefined)

const { status, data } = await apiInstance.getWorkflow(
    id
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | The workflow id. | defaults to undefined|


### Return type

**WorkflowDto**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Workflow found. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWorkflows**
> ListWorkflows200Response listWorkflows()

Returns every workflow visible to the API key\'s owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`. 

### Example

```typescript
import {
    WorkflowsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WorkflowsApi(configuration);

let page: number; //1-based page number. Omit for the un-paginated response. (optional) (default to undefined)
let size: number; //Page size. Omit for the un-paginated response. (optional) (default to undefined)

const { status, data } = await apiInstance.listWorkflows(
    page,
    size
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **page** | [**number**] | 1-based page number. Omit for the un-paginated response. | (optional) defaults to undefined|
| **size** | [**number**] | Page size. Omit for the un-paginated response. | (optional) defaults to undefined|


### Return type

**ListWorkflows200Response**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Workflows listed successfully. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

