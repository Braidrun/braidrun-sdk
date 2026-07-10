# WebhookTriggersApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**respondToApprovalViaLink**](WebhookTriggersApi.md#respondtoapprovalvialink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML) |
| [**respondToApprovalViaWebhook**](WebhookTriggersApi.md#respondtoapprovalviawebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook |
| [**triggerWebhook**](WebhookTriggersApi.md#triggerwebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook |
| [**triggerWebhookLegacy**](WebhookTriggersApi.md#triggerwebhooklegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL) |



## respondToApprovalViaLink

> string respondToApprovalViaLink(approvalId, decision, confirm, comment)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without &#x60;?confirm&#x3D;1&#x60; renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user\&#39;s   behalf). * A GET with &#x60;?confirm&#x3D;1&#x60; records the decision.  The API key (scope &#x60;APPROVAL_RESPOND&#x60;) is supplied via bearer header, &#x60;X-API-Key&#x60;, or the &#x60;api_key&#x60; query parameter. 

### Example

```ts
import {
  Configuration,
  WebhookTriggersApi,
} from 'braidrun-sdk';
import type { RespondToApprovalViaLinkRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new WebhookTriggersApi(config);

  const body = {
    // string | The approval id.
    approvalId: approvalId_example,
    // 'approve' | 'reject' | The decision to record.
    decision: decision_example,
    // '1' | Set to `1` to actually record the decision. (optional)
    confirm: confirm_example,
    // string | Optional comment to attach to the decision. (optional)
    comment: comment_example,
  } satisfies RespondToApprovalViaLinkRequest;

  try {
    const data = await api.respondToApprovalViaLink(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **approvalId** | `string` | The approval id. | [Defaults to `undefined`] |
| **decision** | `approve`, `reject` | The decision to record. | [Defaults to `undefined`] [Enum: approve, reject] |
| **confirm** | `1` | Set to &#x60;1&#x60; to actually record the decision. | [Optional] [Defaults to `undefined`] [Enum: 1] |
| **comment** | `string` | Optional comment to attach to the decision. | [Optional] [Defaults to `undefined`] |

### Return type

**string**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `text/html`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Confirmation page or result page. |  -  |
| **401** | API key invalid or missing the &#x60;APPROVAL_RESPOND&#x60; scope. |  -  |
| **429** | Rate limit exceeded. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## respondToApprovalViaWebhook

> ApprovalWebhookResult respondToApprovalViaWebhook(approvalWebhookRequest)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key\&#39;s owner. The key must carry the &#x60;APPROVAL_RESPOND&#x60; scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 

### Example

```ts
import {
  Configuration,
  WebhookTriggersApi,
} from 'braidrun-sdk';
import type { RespondToApprovalViaWebhookRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new WebhookTriggersApi(config);

  const body = {
    // ApprovalWebhookRequest
    approvalWebhookRequest: ...,
  } satisfies RespondToApprovalViaWebhookRequest;

  try {
    const data = await api.respondToApprovalViaWebhook(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **approvalWebhookRequest** | [ApprovalWebhookRequest](ApprovalWebhookRequest.md) |  | |

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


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

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## triggerWebhook

> WebhookTriggerResponse triggerWebhook(webhookId, requestBody)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (&#x60;apiKeyId&#x60;), send that key as   a bearer token. The key must carry the &#x60;WEBHOOK_TRIGGER&#x60; scope. * If the webhook uses a legacy HMAC secret (&#x60;secretKey&#x60;), send the   hex HMAC-SHA256 of the raw request body in the &#x60;X-Webhook-Signature&#x60;   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook\&#39;s &#x60;variableMapping&#x60; decides how its fields become workflow inputs. The payload is capped at 1 MB. 

### Example

```ts
import {
  Configuration,
  WebhookTriggersApi,
} from 'braidrun-sdk';
import type { TriggerWebhookRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // To configure API key authorization: WebhookSignature
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new WebhookTriggersApi(config);

  const body = {
    // string | The webhook id.
    webhookId: webhookId_example,
    // { [key: string]: any; } (optional)
    requestBody: Object,
  } satisfies TriggerWebhookRequest;

  try {
    const data = await api.triggerWebhook(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **webhookId** | `string` | The webhook id. | [Defaults to `undefined`] |
| **requestBody** | `{ [key: string]: any; }` |  | [Optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Workflow execution started. |  -  |
| **400** | Invalid JSON payload. |  -  |
| **401** | Invalid credentials for this webhook. |  -  |
| **403** | The request\&#39;s source IP is not in the webhook\&#39;s allow-list. |  -  |
| **404** | The requested resource was not found. |  -  |
| **409** | The webhook is disabled. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## triggerWebhookLegacy

> WebhookTriggerResponse triggerWebhookLegacy(webhookId, requestBody)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to &#x60;POST /api/webhooks/{webhookId}/trigger&#x60;. Retained for existing deployments that stored only the webhook id. 

### Example

```ts
import {
  Configuration,
  WebhookTriggersApi,
} from 'braidrun-sdk';
import type { TriggerWebhookLegacyRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // To configure API key authorization: WebhookSignature
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new WebhookTriggersApi(config);

  const body = {
    // string | The webhook id.
    webhookId: webhookId_example,
    // { [key: string]: any; } (optional)
    requestBody: Object,
  } satisfies TriggerWebhookLegacyRequest;

  try {
    const data = await api.triggerWebhookLegacy(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **webhookId** | `string` | The webhook id. | [Defaults to `undefined`] |
| **requestBody** | `{ [key: string]: any; }` |  | [Optional] |

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Workflow execution started. |  -  |
| **400** | Invalid JSON payload. |  -  |
| **401** | Invalid credentials for this webhook. |  -  |
| **403** | The request\&#39;s source IP is not in the webhook\&#39;s allow-list. |  -  |
| **404** | The requested resource was not found. |  -  |
| **409** | The webhook is disabled. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

