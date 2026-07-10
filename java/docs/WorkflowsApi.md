# WorkflowsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**executeWorkflow**](WorkflowsApi.md#executeWorkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution |
| [**getWorkflow**](WorkflowsApi.md#getWorkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition |
| [**listWorkflows**](WorkflowsApi.md#listWorkflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows |


<a id="executeWorkflow"></a>
# **executeWorkflow**
> ExecutionResponse executeWorkflow(id, executeWorkflowRequest)

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (&#x60;202 Accepted&#x60;) with an execution id; poll &#x60;GET /api/v1/executions/{id}&#x60; for progress.  **Required scope:** &#x60;WORKFLOW_EXECUTE&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WorkflowsApi;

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

    WorkflowsApi apiInstance = new WorkflowsApi(defaultClient);
    String id = "id_example"; // String | The workflow id.
    ExecuteWorkflowRequest executeWorkflowRequest = new ExecuteWorkflowRequest(); // ExecuteWorkflowRequest | 
    try {
      ExecutionResponse result = apiInstance.executeWorkflow(id, executeWorkflowRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WorkflowsApi#executeWorkflow");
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
| **id** | **String**| The workflow id. | |
| **executeWorkflowRequest** | [**ExecuteWorkflowRequest**](ExecuteWorkflowRequest.md)|  | [optional] |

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
| **202** | Execution accepted and started. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **403** | The requested model is not available in the caller&#39;s region.  |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="getWorkflow"></a>
# **getWorkflow**
> WorkflowDto getWorkflow(id)

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WorkflowsApi;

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

    WorkflowsApi apiInstance = new WorkflowsApi(defaultClient);
    String id = "id_example"; // String | The workflow id.
    try {
      WorkflowDto result = apiInstance.getWorkflow(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WorkflowsApi#getWorkflow");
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
| **id** | **String**| The workflow id. | |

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
| **200** | Workflow found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="listWorkflows"></a>
# **listWorkflows**
> ListWorkflows200Response listWorkflows(page, size)

List the caller&#39;s workflows

Returns every workflow visible to the API key&#39;s owner.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a &#x60;WorkflowListEnvelope&#x60;   (&#x60;{ workflows, total }&#x60;). * With &#x60;page&#x60; and/or &#x60;size&#x60; the response is a page envelope   (&#x60;{ items, total, page, size }&#x60;).  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WorkflowsApi;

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

    WorkflowsApi apiInstance = new WorkflowsApi(defaultClient);
    Integer page = 56; // Integer | 1-based page number. Omit for the un-paginated response.
    Integer size = 56; // Integer | Page size. Omit for the un-paginated response.
    try {
      ListWorkflows200Response result = apiInstance.listWorkflows(page, size);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WorkflowsApi#listWorkflows");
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
| **200** | Workflows listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

