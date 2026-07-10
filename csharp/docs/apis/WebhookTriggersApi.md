# Braidrun.Sdk.Api.WebhookTriggersApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**RespondToApprovalViaLink**](WebhookTriggersApi.md#respondtoapprovalvialink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML) |
| [**RespondToApprovalViaWebhook**](WebhookTriggersApi.md#respondtoapprovalviawebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook |
| [**TriggerWebhook**](WebhookTriggersApi.md#triggerwebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook |
| [**TriggerWebhookLegacy**](WebhookTriggersApi.md#triggerwebhooklegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL) |

<a id="respondtoapprovalvialink"></a>
# **RespondToApprovalViaLink**
> string RespondToApprovalViaLink (string approvalId, string decision, string confirm = null, string comment = null)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **approvalId** | **string** | The approval id. |  |
| **decision** | **string** | The decision to record. |  |
| **confirm** | **string** | Set to &#x60;1&#x60; to actually record the decision. | [optional]  |
| **comment** | **string** | Optional comment to attach to the decision. | [optional]  |

### Return type

**string**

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

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="respondtoapprovalviawebhook"></a>
# **RespondToApprovalViaWebhook**
> ApprovalWebhookResult RespondToApprovalViaWebhook (ApprovalWebhookRequest approvalWebhookRequest)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **approvalWebhookRequest** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md) |  |  |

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

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="triggerwebhook"></a>
# **TriggerWebhook**
> WebhookTriggerResponse TriggerWebhook (string webhookId, Dictionary<string, Object> requestBody = null)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **webhookId** | **string** | The webhook id. |  |
| **requestBody** | [**Dictionary&lt;string, Object&gt;**](Object.md) |  | [optional]  |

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

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="triggerwebhooklegacy"></a>
# **TriggerWebhookLegacy**
> WebhookTriggerResponse TriggerWebhookLegacy (string webhookId, Dictionary<string, Object> requestBody = null)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **webhookId** | **string** | The webhook id. |  |
| **requestBody** | [**Dictionary&lt;string, Object&gt;**](Object.md) |  | [optional]  |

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

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

