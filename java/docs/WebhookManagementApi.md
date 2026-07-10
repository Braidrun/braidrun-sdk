# WebhookManagementApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createWebhook**](WebhookManagementApi.md#createWebhook) | **POST** /api/webhooks | Create a webhook |
| [**deleteWebhook**](WebhookManagementApi.md#deleteWebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook |
| [**getWebhook**](WebhookManagementApi.md#getWebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id |
| [**getWebhookStats**](WebhookManagementApi.md#getWebhookStats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook |
| [**listWebhooks**](WebhookManagementApi.md#listWebhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks |
| [**listWorkflowWebhooks**](WebhookManagementApi.md#listWorkflowWebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks |
| [**updateWebhook**](WebhookManagementApi.md#updateWebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook |


<a id="createWebhook"></a>
# **createWebhook**
> WebhookRegistration createWebhook(createWebhookRequest)

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (&#x60;apiKeyId&#x60;) over the legacy HMAC &#x60;secretKey&#x60;.  May be rejected by plan/quota feature gates (&#x60;402&#x60;/&#x60;403&#x60;). 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookManagementApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure HTTP bearer authorization: SessionAuth
    HttpBearerAuth SessionAuth = (HttpBearerAuth) defaultClient.getAuthentication("SessionAuth");
    SessionAuth.setBearerToken("BEARER TOKEN");

    WebhookManagementApi apiInstance = new WebhookManagementApi(defaultClient);
    CreateWebhookRequest createWebhookRequest = new CreateWebhookRequest(); // CreateWebhookRequest | 
    try {
      WebhookRegistration result = apiInstance.createWebhook(createWebhookRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookManagementApi#createWebhook");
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
| **createWebhookRequest** | [**CreateWebhookRequest**](CreateWebhookRequest.md)|  | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Webhook created. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **402** | The account&#39;s plan does not permit creating more webhooks. |  -  |
| **403** | This feature is not available for the account. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

<a id="deleteWebhook"></a>
# **deleteWebhook**
> deleteWebhook(webhookId)

Delete a webhook

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookManagementApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure HTTP bearer authorization: SessionAuth
    HttpBearerAuth SessionAuth = (HttpBearerAuth) defaultClient.getAuthentication("SessionAuth");
    SessionAuth.setBearerToken("BEARER TOKEN");

    WebhookManagementApi apiInstance = new WebhookManagementApi(defaultClient);
    String webhookId = "webhookId_example"; // String | The webhook id.
    try {
      apiInstance.deleteWebhook(webhookId);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookManagementApi#deleteWebhook");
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
| **webhookId** | **String**| The webhook id. | |

### Return type

null (empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Webhook deleted. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

<a id="getWebhook"></a>
# **getWebhook**
> WebhookRegistration getWebhook(webhookId)

Get a webhook by id

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookManagementApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure HTTP bearer authorization: SessionAuth
    HttpBearerAuth SessionAuth = (HttpBearerAuth) defaultClient.getAuthentication("SessionAuth");
    SessionAuth.setBearerToken("BEARER TOKEN");

    WebhookManagementApi apiInstance = new WebhookManagementApi(defaultClient);
    String webhookId = "webhookId_example"; // String | The webhook id.
    try {
      WebhookRegistration result = apiInstance.getWebhook(webhookId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookManagementApi#getWebhook");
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
| **webhookId** | **String**| The webhook id. | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhook found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

<a id="getWebhookStats"></a>
# **getWebhookStats**
> WebhookStatsResponse getWebhookStats(webhookId, range, granularity)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookManagementApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure HTTP bearer authorization: SessionAuth
    HttpBearerAuth SessionAuth = (HttpBearerAuth) defaultClient.getAuthentication("SessionAuth");
    SessionAuth.setBearerToken("BEARER TOKEN");

    WebhookManagementApi apiInstance = new WebhookManagementApi(defaultClient);
    String webhookId = "webhookId_example"; // String | The webhook id.
    String range = "24h"; // String | Time window to report over. Defaults to `7d`.
    String granularity = "hour"; // String | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise. 
    try {
      WebhookStatsResponse result = apiInstance.getWebhookStats(webhookId, range, granularity);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookManagementApi#getWebhookStats");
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
| **webhookId** | **String**| The webhook id. | |
| **range** | **String**| Time window to report over. Defaults to &#x60;7d&#x60;. | [optional] [default to 7d] [enum: 24h, 7d, 30d] |
| **granularity** | **String**| Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [optional] [enum: hour, day] |

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Statistics returned. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

<a id="listWebhooks"></a>
# **listWebhooks**
> ListWebhooks200Response listWebhooks(page, size)

List the caller&#39;s webhooks

Lists every webhook registration owned by the caller.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookManagementApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure HTTP bearer authorization: SessionAuth
    HttpBearerAuth SessionAuth = (HttpBearerAuth) defaultClient.getAuthentication("SessionAuth");
    SessionAuth.setBearerToken("BEARER TOKEN");

    WebhookManagementApi apiInstance = new WebhookManagementApi(defaultClient);
    Integer page = 56; // Integer | 1-based page number. Omit for the un-paginated response.
    Integer size = 56; // Integer | Page size. Omit for the un-paginated response.
    try {
      ListWebhooks200Response result = apiInstance.listWebhooks(page, size);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookManagementApi#listWebhooks");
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

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhooks listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **500** | An unexpected server error occurred. |  -  |

<a id="listWorkflowWebhooks"></a>
# **listWorkflowWebhooks**
> ListWebhooks200Response listWorkflowWebhooks(workflowId, page, size)

List a workflow&#39;s webhooks

Lists the webhooks registered against a single workflow.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookManagementApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure HTTP bearer authorization: SessionAuth
    HttpBearerAuth SessionAuth = (HttpBearerAuth) defaultClient.getAuthentication("SessionAuth");
    SessionAuth.setBearerToken("BEARER TOKEN");

    WebhookManagementApi apiInstance = new WebhookManagementApi(defaultClient);
    String workflowId = "workflowId_example"; // String | The workflow id.
    Integer page = 56; // Integer | 1-based page number. Omit for the un-paginated response.
    Integer size = 56; // Integer | Page size. Omit for the un-paginated response.
    try {
      ListWebhooks200Response result = apiInstance.listWorkflowWebhooks(workflowId, page, size);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookManagementApi#listWorkflowWebhooks");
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
| **workflowId** | **String**| The workflow id. | |
| **page** | **Integer**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **Integer**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhooks listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **500** | An unexpected server error occurred. |  -  |

<a id="updateWebhook"></a>
# **updateWebhook**
> WebhookRegistration updateWebhook(webhookId, updateWebhookRequest)

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set &#x60;clearApiKeyId: true&#x60; to detach a bound API key and fall back to legacy HMAC auth. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookManagementApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure HTTP bearer authorization: SessionAuth
    HttpBearerAuth SessionAuth = (HttpBearerAuth) defaultClient.getAuthentication("SessionAuth");
    SessionAuth.setBearerToken("BEARER TOKEN");

    WebhookManagementApi apiInstance = new WebhookManagementApi(defaultClient);
    String webhookId = "webhookId_example"; // String | The webhook id.
    UpdateWebhookRequest updateWebhookRequest = new UpdateWebhookRequest(); // UpdateWebhookRequest | 
    try {
      WebhookRegistration result = apiInstance.updateWebhook(webhookId, updateWebhookRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookManagementApi#updateWebhook");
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
| **webhookId** | **String**| The webhook id. | |
| **updateWebhookRequest** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md)|  | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhook updated. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

