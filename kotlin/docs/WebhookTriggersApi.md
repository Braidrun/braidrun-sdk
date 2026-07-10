# WebhookTriggersApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**respondToApprovalViaLink**](WebhookTriggersApi.md#respondToApprovalViaLink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML) |
| [**respondToApprovalViaWebhook**](WebhookTriggersApi.md#respondToApprovalViaWebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook |
| [**triggerWebhook**](WebhookTriggersApi.md#triggerWebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook |
| [**triggerWebhookLegacy**](WebhookTriggersApi.md#triggerWebhookLegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL) |


<a id="respondToApprovalViaLink"></a>
# **respondToApprovalViaLink**
> kotlin.String respondToApprovalViaLink(approvalId, decision, confirm, comment)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without &#x60;?confirm&#x3D;1&#x60; renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user&#39;s   behalf). * A GET with &#x60;?confirm&#x3D;1&#x60; records the decision.  The API key (scope &#x60;APPROVAL_RESPOND&#x60;) is supplied via bearer header, &#x60;X-API-Key&#x60;, or the &#x60;api_key&#x60; query parameter. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookTriggersApi()
val approvalId : kotlin.String = approvalId_example // kotlin.String | The approval id.
val decision : kotlin.String = decision_example // kotlin.String | The decision to record.
val confirm : kotlin.String = confirm_example // kotlin.String | Set to `1` to actually record the decision.
val comment : kotlin.String = comment_example // kotlin.String | Optional comment to attach to the decision.
try {
    val result : kotlin.String = apiInstance.respondToApprovalViaLink(approvalId, decision, confirm, comment)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookTriggersApi#respondToApprovalViaLink")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookTriggersApi#respondToApprovalViaLink")
    e.printStackTrace()
}
```

### Parameters
| **approvalId** | **kotlin.String**| The approval id. | |
| **decision** | **kotlin.String**| The decision to record. | [enum: approve, reject] |
| **confirm** | **kotlin.String**| Set to &#x60;1&#x60; to actually record the decision. | [optional] [enum: 1] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **comment** | **kotlin.String**| Optional comment to attach to the decision. | [optional] |

### Return type

**kotlin.String**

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
 - **Accept**: Not defined

<a id="respondToApprovalViaWebhook"></a>
# **respondToApprovalViaWebhook**
> ApprovalWebhookResult respondToApprovalViaWebhook(approvalWebhookRequest)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key&#39;s owner. The key must carry the &#x60;APPROVAL_RESPOND&#x60; scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookTriggersApi()
val approvalWebhookRequest : ApprovalWebhookRequest =  // ApprovalWebhookRequest | 
try {
    val result : ApprovalWebhookResult = apiInstance.respondToApprovalViaWebhook(approvalWebhookRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookTriggersApi#respondToApprovalViaWebhook")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookTriggersApi#respondToApprovalViaWebhook")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approvalWebhookRequest** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md)|  | |

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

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

<a id="triggerWebhook"></a>
# **triggerWebhook**
> WebhookTriggerResponse triggerWebhook(webhookId, requestBody)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (&#x60;apiKeyId&#x60;), send that key as   a bearer token. The key must carry the &#x60;WEBHOOK_TRIGGER&#x60; scope. * If the webhook uses a legacy HMAC secret (&#x60;secretKey&#x60;), send the   hex HMAC-SHA256 of the raw request body in the &#x60;X-Webhook-Signature&#x60;   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook&#39;s &#x60;variableMapping&#x60; decides how its fields become workflow inputs. The payload is capped at 1 MB. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookTriggersApi()
val webhookId : kotlin.String = webhookId_example // kotlin.String | The webhook id.
val requestBody : kotlin.collections.Map<kotlin.String, kotlin.Any> = Object // kotlin.collections.Map<kotlin.String, kotlin.Any> | 
try {
    val result : WebhookTriggerResponse = apiInstance.triggerWebhook(webhookId, requestBody)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookTriggersApi#triggerWebhook")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookTriggersApi#triggerWebhook")
    e.printStackTrace()
}
```

### Parameters
| **webhookId** | **kotlin.String**| The webhook id. | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **requestBody** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md)|  | [optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure WebhookSignature:
    ApiClient.apiKey["X-Webhook-Signature"] = ""
    ApiClient.apiKeyPrefix["X-Webhook-Signature"] = ""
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

<a id="triggerWebhookLegacy"></a>
# **triggerWebhookLegacy**
> WebhookTriggerResponse triggerWebhookLegacy(webhookId, requestBody)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to &#x60;POST /api/webhooks/{webhookId}/trigger&#x60;. Retained for existing deployments that stored only the webhook id. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = WebhookTriggersApi()
val webhookId : kotlin.String = webhookId_example // kotlin.String | The webhook id.
val requestBody : kotlin.collections.Map<kotlin.String, kotlin.Any> = Object // kotlin.collections.Map<kotlin.String, kotlin.Any> | 
try {
    val result : WebhookTriggerResponse = apiInstance.triggerWebhookLegacy(webhookId, requestBody)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling WebhookTriggersApi#triggerWebhookLegacy")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling WebhookTriggersApi#triggerWebhookLegacy")
    e.printStackTrace()
}
```

### Parameters
| **webhookId** | **kotlin.String**| The webhook id. | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **requestBody** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md)|  | [optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure WebhookSignature:
    ApiClient.apiKey["X-Webhook-Signature"] = ""
    ApiClient.apiKeyPrefix["X-Webhook-Signature"] = ""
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

