# BraidrunSdk.WebhookTriggersApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**respondToApprovalViaLink**](WebhookTriggersApi.md#respondToApprovalViaLink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
[**respondToApprovalViaWebhook**](WebhookTriggersApi.md#respondToApprovalViaWebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook
[**triggerWebhook**](WebhookTriggersApi.md#triggerWebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
[**triggerWebhookLegacy**](WebhookTriggersApi.md#triggerWebhookLegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)



## respondToApprovalViaLink

> String respondToApprovalViaLink(approvalId, decision, opts)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without &#x60;?confirm&#x3D;1&#x60; renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user&#39;s   behalf). * A GET with &#x60;?confirm&#x3D;1&#x60; records the decision.  The API key (scope &#x60;APPROVAL_RESPOND&#x60;) is supplied via bearer header, &#x60;X-API-Key&#x60;, or the &#x60;api_key&#x60; query parameter. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure API key authorization: ApiKeyHeader
let ApiKeyHeader = defaultClient.authentications['ApiKeyHeader'];
ApiKeyHeader.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyHeader.apiKeyPrefix = 'Token';
// Configure Bearer (dyk_<id>_<secret>) access token for authorization: ApiKeyAuth
let ApiKeyAuth = defaultClient.authentications['ApiKeyAuth'];
ApiKeyAuth.accessToken = "YOUR ACCESS TOKEN"
// Configure API key authorization: ApiKeyQuery
let ApiKeyQuery = defaultClient.authentications['ApiKeyQuery'];
ApiKeyQuery.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyQuery.apiKeyPrefix = 'Token';

let apiInstance = new BraidrunSdk.WebhookTriggersApi();
let approvalId = "approvalId_example"; // String | The approval id.
let decision = "decision_example"; // String | The decision to record.
let opts = {
  'confirm': "confirm_example", // String | Set to `1` to actually record the decision.
  'comment': "comment_example" // String | Optional comment to attach to the decision.
};
apiInstance.respondToApprovalViaLink(approvalId, decision, opts, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approvalId** | **String**| The approval id. | 
 **decision** | **String**| The decision to record. | 
 **confirm** | **String**| Set to &#x60;1&#x60; to actually record the decision. | [optional] 
 **comment** | **String**| Optional comment to attach to the decision. | [optional] 

### Return type

**String**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/html


## respondToApprovalViaWebhook

> ApprovalWebhookResult respondToApprovalViaWebhook(approvalWebhookRequest)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key&#39;s owner. The key must carry the &#x60;APPROVAL_RESPOND&#x60; scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure API key authorization: ApiKeyHeader
let ApiKeyHeader = defaultClient.authentications['ApiKeyHeader'];
ApiKeyHeader.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyHeader.apiKeyPrefix = 'Token';
// Configure Bearer (dyk_<id>_<secret>) access token for authorization: ApiKeyAuth
let ApiKeyAuth = defaultClient.authentications['ApiKeyAuth'];
ApiKeyAuth.accessToken = "YOUR ACCESS TOKEN"
// Configure API key authorization: ApiKeyQuery
let ApiKeyQuery = defaultClient.authentications['ApiKeyQuery'];
ApiKeyQuery.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyQuery.apiKeyPrefix = 'Token';

let apiInstance = new BraidrunSdk.WebhookTriggersApi();
let approvalWebhookRequest = new BraidrunSdk.ApprovalWebhookRequest(); // ApprovalWebhookRequest | 
apiInstance.respondToApprovalViaWebhook(approvalWebhookRequest, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approvalWebhookRequest** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md)|  | 

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## triggerWebhook

> WebhookTriggerResponse triggerWebhook(webhookId, opts)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (&#x60;apiKeyId&#x60;), send that key as   a bearer token. The key must carry the &#x60;WEBHOOK_TRIGGER&#x60; scope. * If the webhook uses a legacy HMAC secret (&#x60;secretKey&#x60;), send the   hex HMAC-SHA256 of the raw request body in the &#x60;X-Webhook-Signature&#x60;   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook&#39;s &#x60;variableMapping&#x60; decides how its fields become workflow inputs. The payload is capped at 1 MB. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure API key authorization: ApiKeyHeader
let ApiKeyHeader = defaultClient.authentications['ApiKeyHeader'];
ApiKeyHeader.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyHeader.apiKeyPrefix = 'Token';
// Configure API key authorization: WebhookSignature
let WebhookSignature = defaultClient.authentications['WebhookSignature'];
WebhookSignature.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//WebhookSignature.apiKeyPrefix = 'Token';
// Configure Bearer (dyk_<id>_<secret>) access token for authorization: ApiKeyAuth
let ApiKeyAuth = defaultClient.authentications['ApiKeyAuth'];
ApiKeyAuth.accessToken = "YOUR ACCESS TOKEN"
// Configure API key authorization: ApiKeyQuery
let ApiKeyQuery = defaultClient.authentications['ApiKeyQuery'];
ApiKeyQuery.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyQuery.apiKeyPrefix = 'Token';

let apiInstance = new BraidrunSdk.WebhookTriggersApi();
let webhookId = "webhookId_example"; // String | The webhook id.
let opts = {
  'requestBody': {key: null} // {String: Object} | 
};
apiInstance.triggerWebhook(webhookId, opts, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 
 **requestBody** | [**{String: Object}**](Object.md)|  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## triggerWebhookLegacy

> WebhookTriggerResponse triggerWebhookLegacy(webhookId, opts)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to &#x60;POST /api/webhooks/{webhookId}/trigger&#x60;. Retained for existing deployments that stored only the webhook id. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure API key authorization: ApiKeyHeader
let ApiKeyHeader = defaultClient.authentications['ApiKeyHeader'];
ApiKeyHeader.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyHeader.apiKeyPrefix = 'Token';
// Configure API key authorization: WebhookSignature
let WebhookSignature = defaultClient.authentications['WebhookSignature'];
WebhookSignature.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//WebhookSignature.apiKeyPrefix = 'Token';
// Configure Bearer (dyk_<id>_<secret>) access token for authorization: ApiKeyAuth
let ApiKeyAuth = defaultClient.authentications['ApiKeyAuth'];
ApiKeyAuth.accessToken = "YOUR ACCESS TOKEN"
// Configure API key authorization: ApiKeyQuery
let ApiKeyQuery = defaultClient.authentications['ApiKeyQuery'];
ApiKeyQuery.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyQuery.apiKeyPrefix = 'Token';

let apiInstance = new BraidrunSdk.WebhookTriggersApi();
let webhookId = "webhookId_example"; // String | The webhook id.
let opts = {
  'requestBody': {key: null} // {String: Object} | 
};
apiInstance.triggerWebhookLegacy(webhookId, opts, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 
 **requestBody** | [**{String: Object}**](Object.md)|  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

