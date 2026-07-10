# WebhookTriggersApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**respondToApprovalViaLink**](WebhookTriggersApi.md#respondToApprovalViaLink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML) |
| [**respondToApprovalViaWebhook**](WebhookTriggersApi.md#respondToApprovalViaWebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook |
| [**triggerWebhook**](WebhookTriggersApi.md#triggerWebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook |
| [**triggerWebhookLegacy**](WebhookTriggersApi.md#triggerWebhookLegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL) |


<a id="respondToApprovalViaLink"></a>
# **respondToApprovalViaLink**
> String respondToApprovalViaLink(approvalId, decision, confirm, comment)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without &#x60;?confirm&#x3D;1&#x60; renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user&#39;s   behalf). * A GET with &#x60;?confirm&#x3D;1&#x60; records the decision.  The API key (scope &#x60;APPROVAL_RESPOND&#x60;) is supplied via bearer header, &#x60;X-API-Key&#x60;, or the &#x60;api_key&#x60; query parameter. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookTriggersApi;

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

    WebhookTriggersApi apiInstance = new WebhookTriggersApi(defaultClient);
    String approvalId = "approvalId_example"; // String | The approval id.
    String decision = "approve"; // String | The decision to record.
    String confirm = "1"; // String | Set to `1` to actually record the decision.
    String comment = "comment_example"; // String | Optional comment to attach to the decision.
    try {
      String result = apiInstance.respondToApprovalViaLink(approvalId, decision, confirm, comment);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookTriggersApi#respondToApprovalViaLink");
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
| **decision** | **String**| The decision to record. | [enum: approve, reject] |
| **confirm** | **String**| Set to &#x60;1&#x60; to actually record the decision. | [optional] [enum: 1] |
| **comment** | **String**| Optional comment to attach to the decision. | [optional] |

### Return type

**String**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/html

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Confirmation page or result page. |  -  |
| **401** | API key invalid or missing the &#x60;APPROVAL_RESPOND&#x60; scope. |  -  |
| **429** | Rate limit exceeded. |  -  |

<a id="respondToApprovalViaWebhook"></a>
# **respondToApprovalViaWebhook**
> ApprovalWebhookResult respondToApprovalViaWebhook(approvalWebhookRequest)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key&#39;s owner. The key must carry the &#x60;APPROVAL_RESPOND&#x60; scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookTriggersApi;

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

    WebhookTriggersApi apiInstance = new WebhookTriggersApi(defaultClient);
    ApprovalWebhookRequest approvalWebhookRequest = new ApprovalWebhookRequest(); // ApprovalWebhookRequest | 
    try {
      ApprovalWebhookResult result = apiInstance.respondToApprovalViaWebhook(approvalWebhookRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookTriggersApi#respondToApprovalViaWebhook");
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
| **approvalWebhookRequest** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md)|  | |

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Decision recorded. |  -  |
| **400** | Invalid body or decision value. |  -  |
| **401** | Invalid or unauthorized API key. |  -  |
| **403** | The key owner is not an authorized approver. |  -  |
| **404** | Approval not found or not accessible. |  -  |
| **409** | The approval has already been decided. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="triggerWebhook"></a>
# **triggerWebhook**
> WebhookTriggerResponse triggerWebhook(webhookId, requestBody)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (&#x60;apiKeyId&#x60;), send that key as   a bearer token. The key must carry the &#x60;WEBHOOK_TRIGGER&#x60; scope. * If the webhook uses a legacy HMAC secret (&#x60;secretKey&#x60;), send the   hex HMAC-SHA256 of the raw request body in the &#x60;X-Webhook-Signature&#x60;   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook&#39;s &#x60;variableMapping&#x60; decides how its fields become workflow inputs. The payload is capped at 1 MB. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookTriggersApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure API key authorization: ApiKeyHeader
    ApiKeyAuth ApiKeyHeader = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyHeader");
    ApiKeyHeader.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyHeader.setApiKeyPrefix("Token");

    // Configure API key authorization: WebhookSignature
    ApiKeyAuth WebhookSignature = (ApiKeyAuth) defaultClient.getAuthentication("WebhookSignature");
    WebhookSignature.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //WebhookSignature.setApiKeyPrefix("Token");

    // Configure HTTP bearer authorization: ApiKeyAuth
    HttpBearerAuth ApiKeyAuth = (HttpBearerAuth) defaultClient.getAuthentication("ApiKeyAuth");
    ApiKeyAuth.setBearerToken("BEARER TOKEN");

    // Configure API key authorization: ApiKeyQuery
    ApiKeyAuth ApiKeyQuery = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyQuery");
    ApiKeyQuery.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyQuery.setApiKeyPrefix("Token");

    WebhookTriggersApi apiInstance = new WebhookTriggersApi(defaultClient);
    String webhookId = "webhookId_example"; // String | The webhook id.
    Map<String, Object> requestBody = null; // Map<String, Object> | 
    try {
      WebhookTriggerResponse result = apiInstance.triggerWebhook(webhookId, requestBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookTriggersApi#triggerWebhook");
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
| **requestBody** | [**Map&lt;String, Object&gt;**](Object.md)|  | [optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Workflow execution started. |  -  |
| **400** | Invalid JSON payload. |  -  |
| **401** | Invalid credentials for this webhook. |  -  |
| **403** | The request&#39;s source IP is not in the webhook&#39;s allow-list. |  -  |
| **404** | The requested resource was not found. |  -  |
| **409** | The webhook is disabled. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

<a id="triggerWebhookLegacy"></a>
# **triggerWebhookLegacy**
> WebhookTriggerResponse triggerWebhookLegacy(webhookId, requestBody)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to &#x60;POST /api/webhooks/{webhookId}/trigger&#x60;. Retained for existing deployments that stored only the webhook id. 

### Example
```java
// Import classes:
import com.braidrun.sdk.ApiClient;
import com.braidrun.sdk.ApiException;
import com.braidrun.sdk.Configuration;
import com.braidrun.sdk.auth.*;
import com.braidrun.sdk.models.*;
import com.braidrun.sdk.api.WebhookTriggersApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://braidrun.com");
    
    // Configure API key authorization: ApiKeyHeader
    ApiKeyAuth ApiKeyHeader = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyHeader");
    ApiKeyHeader.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyHeader.setApiKeyPrefix("Token");

    // Configure API key authorization: WebhookSignature
    ApiKeyAuth WebhookSignature = (ApiKeyAuth) defaultClient.getAuthentication("WebhookSignature");
    WebhookSignature.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //WebhookSignature.setApiKeyPrefix("Token");

    // Configure HTTP bearer authorization: ApiKeyAuth
    HttpBearerAuth ApiKeyAuth = (HttpBearerAuth) defaultClient.getAuthentication("ApiKeyAuth");
    ApiKeyAuth.setBearerToken("BEARER TOKEN");

    // Configure API key authorization: ApiKeyQuery
    ApiKeyAuth ApiKeyQuery = (ApiKeyAuth) defaultClient.getAuthentication("ApiKeyQuery");
    ApiKeyQuery.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //ApiKeyQuery.setApiKeyPrefix("Token");

    WebhookTriggersApi apiInstance = new WebhookTriggersApi(defaultClient);
    String webhookId = "webhookId_example"; // String | The webhook id.
    Map<String, Object> requestBody = null; // Map<String, Object> | 
    try {
      WebhookTriggerResponse result = apiInstance.triggerWebhookLegacy(webhookId, requestBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling WebhookTriggersApi#triggerWebhookLegacy");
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
| **requestBody** | [**Map&lt;String, Object&gt;**](Object.md)|  | [optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Workflow execution started. |  -  |
| **400** | Invalid JSON payload. |  -  |
| **401** | Invalid credentials for this webhook. |  -  |
| **403** | The request&#39;s source IP is not in the webhook&#39;s allow-list. |  -  |
| **404** | The requested resource was not found. |  -  |
| **409** | The webhook is disabled. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

