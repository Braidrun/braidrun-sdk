# ApprovalsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**approveApproval**](ApprovalsApi.md#approveApproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval |
| [**getApproval**](ApprovalsApi.md#getApproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval |
| [**listApprovals**](ApprovalsApi.md#listApprovals) | **GET** /api/v1/approvals | List approvals |
| [**listExecutionApprovals**](ApprovalsApi.md#listExecutionApprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution |
| [**rejectApproval**](ApprovalsApi.md#rejectApproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval |


<a id="approveApproval"></a>
# **approveApproval**
> ApprovalRecord approveApproval(approvalId, approvalDecisionRequest)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ApprovalsApi;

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

    ApprovalsApi apiInstance = new ApprovalsApi(defaultClient);
    String approvalId = "approvalId_example"; // String | The approval id.
    ApprovalDecisionRequest approvalDecisionRequest = new ApprovalDecisionRequest(); // ApprovalDecisionRequest | 
    try {
      ApprovalRecord result = apiInstance.approveApproval(approvalId, approvalDecisionRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApprovalsApi#approveApproval");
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
| **approvalId** | **String**| The approval id. | |
| **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approval recorded. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="getApproval"></a>
# **getApproval**
> ApprovalRecord getApproval(approvalId)

Get a single approval

Returns one approval with its full &#x60;reviewableGroups[].items&#x60; payload.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ApprovalsApi;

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

    ApprovalsApi apiInstance = new ApprovalsApi(defaultClient);
    String approvalId = "approvalId_example"; // String | The approval id.
    try {
      ApprovalRecord result = apiInstance.getApproval(approvalId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApprovalsApi#getApproval");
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
| **approvalId** | **String**| The approval id. | |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approval found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="listApprovals"></a>
# **listApprovals**
> ApprovalListResponse listApprovals(status, page, size)

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full &#x60;reviewableGroups[].items&#x60;.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ApprovalsApi;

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

    ApprovalsApi apiInstance = new ApprovalsApi(defaultClient);
    ApprovalStatusEnum status = ApprovalStatusEnum.fromValue("PENDING"); // ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`).
    Integer page = 56; // Integer | 1-based page number. Omit for the un-paginated response.
    Integer size = 56; // Integer | Page size. Omit for the un-paginated response.
    try {
      ApprovalListResponse result = apiInstance.listApprovals(status, page, size);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApprovalsApi#listApprovals");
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
| **status** | [**ApprovalStatusEnum**](.md)| Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional] [enum: PENDING, APPROVED, REJECTED, EXPIRED] |
| **page** | **Integer**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approvals listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="listExecutionApprovals"></a>
# **listExecutionApprovals**
> ApprovalListResponse listExecutionApprovals(executionId, page, size)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ApprovalsApi;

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

    ApprovalsApi apiInstance = new ApprovalsApi(defaultClient);
    String executionId = "executionId_example"; // String | The execution whose approvals should be listed.
    Integer page = 56; // Integer | 1-based page number. Omit for the un-paginated response.
    Integer size = 56; // Integer | Page size. Omit for the un-paginated response.
    try {
      ApprovalListResponse result = apiInstance.listExecutionApprovals(executionId, page, size);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApprovalsApi#listExecutionApprovals");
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
| **executionId** | **String**| The execution whose approvals should be listed. | |
| **page** | **Integer**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approvals listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="rejectApproval"></a>
# **rejectApproval**
> ApprovalRecord rejectApproval(approvalId, approvalDecisionRequest)

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.ApprovalsApi;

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

    ApprovalsApi apiInstance = new ApprovalsApi(defaultClient);
    String approvalId = "approvalId_example"; // String | The approval id.
    ApprovalDecisionRequest approvalDecisionRequest = new ApprovalDecisionRequest(); // ApprovalDecisionRequest | 
    try {
      ApprovalRecord result = apiInstance.rejectApproval(approvalId, approvalDecisionRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApprovalsApi#rejectApproval");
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
| **approvalId** | **String**| The approval id. | |
| **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Rejection recorded. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

