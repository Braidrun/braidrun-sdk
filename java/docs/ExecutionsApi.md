# ExecutionsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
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
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ExecutionsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure API key authorization: ApiKeyHeader
    ApiKeyAuth ApiKeyHeader = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyHeader");
    ApiKeyHeader.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyHeader.setApiKeyPrefix("Token");

    // Configure HTTP bearer authorization: ApiKeyAuth
    HttpBearerAuth ApiKeyAuth = (HttpBearerAuth) defaultClient.getAuthentication("ApiKeyAuth");
    ApiKeyAuth.setBearerToken("BEARER TOKEN");

    // Configure API key authorization: ApiKeyQuery
    ApiKeyAuth ApiKeyQuery = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyQuery");
    ApiKeyQuery.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyQuery.setApiKeyPrefix("Token");

    ExecutionsApi apiInstance = new ExecutionsApi(defaultClient);
    String id = "id_example"; // String | The execution id.
    try {
      CancelExecutionResponse result = apiInstance.cancelExecution(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ExecutionsApi#cancelExecution");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**| The execution id. | |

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

<a id="getExecution"></a>
# **getExecution**
> ExecutionStatus getExecution(id)

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ExecutionsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure API key authorization: ApiKeyHeader
    ApiKeyAuth ApiKeyHeader = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyHeader");
    ApiKeyHeader.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyHeader.setApiKeyPrefix("Token");

    // Configure HTTP bearer authorization: ApiKeyAuth
    HttpBearerAuth ApiKeyAuth = (HttpBearerAuth) defaultClient.getAuthentication("ApiKeyAuth");
    ApiKeyAuth.setBearerToken("BEARER TOKEN");

    // Configure API key authorization: ApiKeyQuery
    ApiKeyAuth ApiKeyQuery = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyQuery");
    ApiKeyQuery.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyQuery.setApiKeyPrefix("Token");

    ExecutionsApi apiInstance = new ExecutionsApi(defaultClient);
    String id = "id_example"; // String | The execution id.
    try {
      ExecutionStatus result = apiInstance.getExecution(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ExecutionsApi#getExecution");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**| The execution id. | |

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

<a id="getExecutionResult"></a>
# **getExecutionResult**
> ExecutionResult getExecutionResult(id)

Get the final result of an execution

Returns the execution&#39;s step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ExecutionsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure API key authorization: ApiKeyHeader
    ApiKeyAuth ApiKeyHeader = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyHeader");
    ApiKeyHeader.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyHeader.setApiKeyPrefix("Token");

    // Configure HTTP bearer authorization: ApiKeyAuth
    HttpBearerAuth ApiKeyAuth = (HttpBearerAuth) defaultClient.getAuthentication("ApiKeyAuth");
    ApiKeyAuth.setBearerToken("BEARER TOKEN");

    // Configure API key authorization: ApiKeyQuery
    ApiKeyAuth ApiKeyQuery = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyQuery");
    ApiKeyQuery.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyQuery.setApiKeyPrefix("Token");

    ExecutionsApi apiInstance = new ExecutionsApi(defaultClient);
    String id = "id_example"; // String | The execution id.
    try {
      ExecutionResult result = apiInstance.getExecutionResult(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ExecutionsApi#getExecutionResult");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**| The execution id. | |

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

<a id="listExecutions"></a>
# **listExecutions**
> PaginatedExecutions listExecutions(page, size, workflowId, status)

List executions

Returns a page of executions owned by / accessible to the API key&#39;s owner, most recent first.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ExecutionsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure API key authorization: ApiKeyHeader
    ApiKeyAuth ApiKeyHeader = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyHeader");
    ApiKeyHeader.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyHeader.setApiKeyPrefix("Token");

    // Configure HTTP bearer authorization: ApiKeyAuth
    HttpBearerAuth ApiKeyAuth = (HttpBearerAuth) defaultClient.getAuthentication("ApiKeyAuth");
    ApiKeyAuth.setBearerToken("BEARER TOKEN");

    // Configure API key authorization: ApiKeyQuery
    ApiKeyAuth ApiKeyQuery = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyQuery");
    ApiKeyQuery.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyQuery.setApiKeyPrefix("Token");

    ExecutionsApi apiInstance = new ExecutionsApi(defaultClient);
    Integer page = 56; // Integer | 1-based page number. Omit for the un-paginated response.
    Integer size = 56; // Integer | Page size. Omit for the un-paginated response.
    String workflowId = "workflowId_example"; // String | Restrict the list to executions of this workflow.
    ExecutionStatusEnum status = ExecutionStatusEnum.fromValue("PENDING"); // ExecutionStatusEnum | Restrict the list to executions with this status.
    try {
      PaginatedExecutions result = apiInstance.listExecutions(page, size, workflowId, status);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ExecutionsApi#listExecutions");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **page** | **Integer**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer**| Page size. Omit for the un-paginated response. | [optional] |
| **workflowId** | **String**| Restrict the list to executions of this workflow. | [optional] |
| **status** | [**ExecutionStatusEnum**](.md)| Restrict the list to executions with this status. | [optional] [enum: PENDING, RUNNING, COMPLETED, FAILED, CANCELLED, INTERRUPTED] |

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

