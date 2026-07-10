# braidrun_sdk.api.WebhookTriggersApi

## Load the API package
```dart
import 'package:braidrun_sdk/api.dart';
```

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**respondToApprovalViaLink**](WebhookTriggersApi.md#respondtoapprovalvialink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
[**respondToApprovalViaWebhook**](WebhookTriggersApi.md#respondtoapprovalviawebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook
[**triggerWebhook**](WebhookTriggersApi.md#triggerwebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
[**triggerWebhookLegacy**](WebhookTriggersApi.md#triggerwebhooklegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)


# **respondToApprovalViaLink**
> String respondToApprovalViaLink(approvalId, decision, confirm, comment)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKeyPrefix = 'Bearer';
// TODO Configure HTTP Bearer authorization: ApiKeyAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken(yourTokenGeneratorFunction);
// TODO Configure API key authorization: ApiKeyQuery
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKeyPrefix = 'Bearer';

final api_instance = WebhookTriggersApi();
final approvalId = approvalId_example; // String | The approval id.
final decision = decision_example; // String | The decision to record.
final confirm = confirm_example; // String | Set to `1` to actually record the decision.
final comment = comment_example; // String | Optional comment to attach to the decision.

try {
    final result = api_instance.respondToApprovalViaLink(approvalId, decision, confirm, comment);
    print(result);
} catch (e) {
    print('Exception when calling WebhookTriggersApi->respondToApprovalViaLink: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approvalId** | **String**| The approval id. | 
 **decision** | **String**| The decision to record. | 
 **confirm** | **String**| Set to `1` to actually record the decision. | [optional] 
 **comment** | **String**| Optional comment to attach to the decision. | [optional] 

### Return type

**String**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/html

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **respondToApprovalViaWebhook**
> ApprovalWebhookResult respondToApprovalViaWebhook(approvalWebhookRequest)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKeyPrefix = 'Bearer';
// TODO Configure HTTP Bearer authorization: ApiKeyAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken(yourTokenGeneratorFunction);
// TODO Configure API key authorization: ApiKeyQuery
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKeyPrefix = 'Bearer';

final api_instance = WebhookTriggersApi();
final approvalWebhookRequest = ApprovalWebhookRequest(); // ApprovalWebhookRequest | 

try {
    final result = api_instance.respondToApprovalViaWebhook(approvalWebhookRequest);
    print(result);
} catch (e) {
    print('Exception when calling WebhookTriggersApi->respondToApprovalViaWebhook: $e\n');
}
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **triggerWebhook**
> WebhookTriggerResponse triggerWebhook(webhookId, requestBody)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKeyPrefix = 'Bearer';
// TODO Configure API key authorization: WebhookSignature
//defaultApiClient.getAuthentication<ApiKeyAuth>('WebhookSignature').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('WebhookSignature').apiKeyPrefix = 'Bearer';
// TODO Configure HTTP Bearer authorization: ApiKeyAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken(yourTokenGeneratorFunction);
// TODO Configure API key authorization: ApiKeyQuery
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKeyPrefix = 'Bearer';

final api_instance = WebhookTriggersApi();
final webhookId = webhookId_example; // String | The webhook id.
final requestBody = Map<String, Object>(); // Map<String, Object> | 

try {
    final result = api_instance.triggerWebhook(webhookId, requestBody);
    print(result);
} catch (e) {
    print('Exception when calling WebhookTriggersApi->triggerWebhook: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 
 **requestBody** | [**Map<String, Object>**](Object.md)|  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **triggerWebhookLegacy**
> WebhookTriggerResponse triggerWebhookLegacy(webhookId, requestBody)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKeyPrefix = 'Bearer';
// TODO Configure API key authorization: WebhookSignature
//defaultApiClient.getAuthentication<ApiKeyAuth>('WebhookSignature').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('WebhookSignature').apiKeyPrefix = 'Bearer';
// TODO Configure HTTP Bearer authorization: ApiKeyAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken(yourTokenGeneratorFunction);
// TODO Configure API key authorization: ApiKeyQuery
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKeyPrefix = 'Bearer';

final api_instance = WebhookTriggersApi();
final webhookId = webhookId_example; // String | The webhook id.
final requestBody = Map<String, Object>(); // Map<String, Object> | 

try {
    final result = api_instance.triggerWebhookLegacy(webhookId, requestBody);
    print(result);
} catch (e) {
    print('Exception when calling WebhookTriggersApi->triggerWebhookLegacy: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 
 **requestBody** | [**Map<String, Object>**](Object.md)|  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

