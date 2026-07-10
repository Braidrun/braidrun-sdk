# ExecutionsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**cancelExecution**](ExecutionsApi.md#cancelExecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution |
| [**getExecution**](ExecutionsApi.md#getExecution) | **GET** /api/v1/executions/{id} | Get execution status |
| [**getExecutionResult**](ExecutionsApi.md#getExecutionResult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution |
| [**listExecutions**](ExecutionsApi.md#listExecutions) | **GET** /api/v1/executions | List executions |


<a id="cancelExecution"></a>
# **cancelExecution**
> CancelExecutionResponse cancelExecution(id)

Cancel a running execution

Requests cancellation of a running execution. Returns &#x60;404&#x60; if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** &#x60;EXECUTION_CANCEL&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ExecutionsApi()
val id : kotlin.String = id_example // kotlin.String | The execution id.
try {
    val result : CancelExecutionResponse = apiInstance.cancelExecution(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ExecutionsApi#cancelExecution")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ExecutionsApi#cancelExecution")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The execution id. | |

### Return type

[**CancelExecutionResponse**](CancelExecutionResponse.md)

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

<a id="getExecution"></a>
# **getExecution**
> ExecutionStatus getExecution(id)

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ExecutionsApi()
val id : kotlin.String = id_example // kotlin.String | The execution id.
try {
    val result : ExecutionStatus = apiInstance.getExecution(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ExecutionsApi#getExecution")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ExecutionsApi#getExecution")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The execution id. | |

### Return type

[**ExecutionStatus**](ExecutionStatus.md)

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

<a id="getExecutionResult"></a>
# **getExecutionResult**
> ExecutionResult getExecutionResult(id)

Get the final result of an execution

Returns the execution&#39;s step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ExecutionsApi()
val id : kotlin.String = id_example // kotlin.String | The execution id.
try {
    val result : ExecutionResult = apiInstance.getExecutionResult(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ExecutionsApi#getExecutionResult")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ExecutionsApi#getExecutionResult")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The execution id. | |

### Return type

[**ExecutionResult**](ExecutionResult.md)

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

<a id="listExecutions"></a>
# **listExecutions**
> PaginatedExecutions listExecutions(page, size, workflowId, status)

List executions

Returns a page of executions owned by / accessible to the API key&#39;s owner, most recent first.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ExecutionsApi()
val page : kotlin.Int = 56 // kotlin.Int | 1-based page number. Omit for the un-paginated response.
val size : kotlin.Int = 56 // kotlin.Int | Page size. Omit for the un-paginated response.
val workflowId : kotlin.String = workflowId_example // kotlin.String | Restrict the list to executions of this workflow.
val status : ExecutionStatusEnum =  // ExecutionStatusEnum | Restrict the list to executions with this status.
try {
    val result : PaginatedExecutions = apiInstance.listExecutions(page, size, workflowId, status)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ExecutionsApi#listExecutions")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ExecutionsApi#listExecutions")
    e.printStackTrace()
}
```

### Parameters
| **page** | **kotlin.Int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **kotlin.Int**| Page size. Omit for the un-paginated response. | [optional] |
| **workflowId** | **kotlin.String**| Restrict the list to executions of this workflow. | [optional] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **status** | [**ExecutionStatusEnum**](.md)| Restrict the list to executions with this status. | [optional] [enum: PENDING, RUNNING, COMPLETED, FAILED, CANCELLED, INTERRUPTED] |

### Return type

[**PaginatedExecutions**](PaginatedExecutions.md)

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

