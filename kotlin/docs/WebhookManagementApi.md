# WebhookManagementApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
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
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookManagementApi()
val createWebhookRequest : CreateWebhookRequest =  // CreateWebhookRequest | 
try {
    val result : WebhookRegistration = apiInstance.createWebhook(createWebhookRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookManagementApi#createWebhook")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookManagementApi#createWebhook")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **createWebhookRequest** | [**CreateWebhookRequest**](CreateWebhookRequest.md)|  | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization


Configure SessionAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure SessionAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="deleteWebhook"></a>
# **deleteWebhook**
> deleteWebhook(webhookId)

Delete a webhook

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookManagementApi()
val webhookId : kotlin.String = webhookId_example // kotlin.String | The webhook id.
try {
    apiInstance.deleteWebhook(webhookId)
} catch (e: ClientException) {
    println("4xx response calling WebhookManagementApi#deleteWebhook")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookManagementApi#deleteWebhook")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhookId** | **kotlin.String**| The webhook id. | |

### Return type

null (empty response body)

### Authorization


Configure SessionAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure SessionAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="getWebhook"></a>
# **getWebhook**
> WebhookRegistration getWebhook(webhookId)

Get a webhook by id

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookManagementApi()
val webhookId : kotlin.String = webhookId_example // kotlin.String | The webhook id.
try {
    val result : WebhookRegistration = apiInstance.getWebhook(webhookId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookManagementApi#getWebhook")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookManagementApi#getWebhook")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhookId** | **kotlin.String**| The webhook id. | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization


Configure SessionAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure SessionAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="getWebhookStats"></a>
# **getWebhookStats**
> WebhookStatsResponse getWebhookStats(webhookId, range, granularity)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookManagementApi()
val webhookId : kotlin.String = webhookId_example // kotlin.String | The webhook id.
val range : kotlin.String = range_example // kotlin.String | Time window to report over. Defaults to `7d`.
val granularity : kotlin.String = granularity_example // kotlin.String | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise. 
try {
    val result : WebhookStatsResponse = apiInstance.getWebhookStats(webhookId, range, granularity)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookManagementApi#getWebhookStats")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookManagementApi#getWebhookStats")
    e.printStackTrace()
}
```

### Parameters
| **webhookId** | **kotlin.String**| The webhook id. | |
| **range** | **kotlin.String**| Time window to report over. Defaults to &#x60;7d&#x60;. | [optional] [default to Range._7d] [enum: 24h, 7d, 30d] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **granularity** | **kotlin.String**| Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [optional] [enum: hour, day] |

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization


Configure SessionAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure SessionAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listWebhooks"></a>
# **listWebhooks**
> ListWebhooks200Response listWebhooks(page, size)

List the caller&#39;s webhooks

Lists every webhook registration owned by the caller.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookManagementApi()
val page : kotlin.Int = 56 // kotlin.Int | 1-based page number. Omit for the un-paginated response.
val size : kotlin.Int = 56 // kotlin.Int | Page size. Omit for the un-paginated response.
try {
    val result : ListWebhooks200Response = apiInstance.listWebhooks(page, size)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookManagementApi#listWebhooks")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookManagementApi#listWebhooks")
    e.printStackTrace()
}
```

### Parameters
| **page** | **kotlin.Int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **size** | **kotlin.Int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization


Configure SessionAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure SessionAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listWorkflowWebhooks"></a>
# **listWorkflowWebhooks**
> ListWebhooks200Response listWorkflowWebhooks(workflowId, page, size)

List a workflow&#39;s webhooks

Lists the webhooks registered against a single workflow.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookManagementApi()
val workflowId : kotlin.String = workflowId_example // kotlin.String | The workflow id.
val page : kotlin.Int = 56 // kotlin.Int | 1-based page number. Omit for the un-paginated response.
val size : kotlin.Int = 56 // kotlin.Int | Page size. Omit for the un-paginated response.
try {
    val result : ListWebhooks200Response = apiInstance.listWorkflowWebhooks(workflowId, page, size)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookManagementApi#listWorkflowWebhooks")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookManagementApi#listWorkflowWebhooks")
    e.printStackTrace()
}
```

### Parameters
| **workflowId** | **kotlin.String**| The workflow id. | |
| **page** | **kotlin.Int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **size** | **kotlin.Int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization


Configure SessionAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure SessionAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="updateWebhook"></a>
# **updateWebhook**
> WebhookRegistration updateWebhook(webhookId, updateWebhookRequest)

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set &#x60;clearApiKeyId: true&#x60; to detach a bound API key and fall back to legacy HMAC auth. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookManagementApi()
val webhookId : kotlin.String = webhookId_example // kotlin.String | The webhook id.
val updateWebhookRequest : UpdateWebhookRequest =  // UpdateWebhookRequest | 
try {
    val result : WebhookRegistration = apiInstance.updateWebhook(webhookId, updateWebhookRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookManagementApi#updateWebhook")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookManagementApi#updateWebhook")
    e.printStackTrace()
}
```

### Parameters
| **webhookId** | **kotlin.String**| The webhook id. | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **updateWebhookRequest** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md)|  | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization


Configure SessionAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure SessionAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

