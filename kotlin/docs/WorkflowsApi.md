# WorkflowsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**executeWorkflow**](WorkflowsApi.md#executeWorkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution |
| [**getWorkflow**](WorkflowsApi.md#getWorkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition |
| [**listWorkflows**](WorkflowsApi.md#listWorkflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows |


<a id="executeWorkflow"></a>
# **executeWorkflow**
> ExecutionResponse executeWorkflow(id, executeWorkflowRequest)

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (&#x60;202 Accepted&#x60;) with an execution id; poll &#x60;GET /api/v1/executions/{id}&#x60; for progress.  **Required scope:** &#x60;WORKFLOW_EXECUTE&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WorkflowsApi()
val id : kotlin.String = id_example // kotlin.String | The workflow id.
val executeWorkflowRequest : ExecuteWorkflowRequest =  // ExecuteWorkflowRequest | 
try {
    val result : ExecutionResponse = apiInstance.executeWorkflow(id, executeWorkflowRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WorkflowsApi#executeWorkflow")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WorkflowsApi#executeWorkflow")
    e.printStackTrace()
}
```

### Parameters
| **id** | **kotlin.String**| The workflow id. | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **executeWorkflowRequest** | [**ExecuteWorkflowRequest**](ExecuteWorkflowRequest.md)|  | [optional] |

### Return type

[**ExecutionResponse**](ExecutionResponse.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="getWorkflow"></a>
# **getWorkflow**
> WorkflowDto getWorkflow(id)

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WorkflowsApi()
val id : kotlin.String = id_example // kotlin.String | The workflow id.
try {
    val result : WorkflowDto = apiInstance.getWorkflow(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WorkflowsApi#getWorkflow")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WorkflowsApi#getWorkflow")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The workflow id. | |

### Return type

[**WorkflowDto**](WorkflowDto.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listWorkflows"></a>
# **listWorkflows**
> ListWorkflows200Response listWorkflows(page, size)

List the caller&#39;s workflows

Returns every workflow visible to the API key&#39;s owner.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a &#x60;WorkflowListEnvelope&#x60;   (&#x60;{ workflows, total }&#x60;). * With &#x60;page&#x60; and/or &#x60;size&#x60; the response is a page envelope   (&#x60;{ items, total, page, size }&#x60;).  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WorkflowsApi()
val page : kotlin.Int = 56 // kotlin.Int | 1-based page number. Omit for the un-paginated response.
val size : kotlin.Int = 56 // kotlin.Int | Page size. Omit for the un-paginated response.
try {
    val result : ListWorkflows200Response = apiInstance.listWorkflows(page, size)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WorkflowsApi#listWorkflows")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WorkflowsApi#listWorkflows")
    e.printStackTrace()
}
```

### Parameters
| **page** | **kotlin.Int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **size** | **kotlin.Int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ListWorkflows200Response**](ListWorkflows200Response.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

