# WebhookTriggersAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**respondToApprovalViaLink**](WebhookTriggersAPI.md#respondtoapprovalvialink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
[**respondToApprovalViaWebhook**](WebhookTriggersAPI.md#respondtoapprovalviawebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook
[**triggerWebhook**](WebhookTriggersAPI.md#triggerwebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
[**triggerWebhookLegacy**](WebhookTriggersAPI.md#triggerwebhooklegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)


# **respondToApprovalViaLink**
```swift
    open class func respondToApprovalViaLink(approvalId: String, decision: Decision_respondToApprovalViaLink, confirm: Confirm_respondToApprovalViaLink? = nil, comment: String? = nil, completion: @escaping (_ data: String?, _ error: Error?) -> Void)
```

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let approvalId = "approvalId_example" // String | The approval id.
let decision = "decision_example" // String | The decision to record.
let confirm = "confirm_example" // String | Set to `1` to actually record the decision. (optional)
let comment = "comment_example" // String | Optional comment to attach to the decision. (optional)

// Approve or reject an approval via a one-click link (returns HTML)
WebhookTriggersAPI.respondToApprovalViaLink(approvalId: approvalId, decision: decision, confirm: confirm, comment: comment) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approvalId** | **String** | The approval id. | 
 **decision** | **String** | The decision to record. | 
 **confirm** | **String** | Set to &#x60;1&#x60; to actually record the decision. | [optional] 
 **comment** | **String** | Optional comment to attach to the decision. | [optional] 

### Return type

**String**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/html

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **respondToApprovalViaWebhook**
```swift
    open class func respondToApprovalViaWebhook(approvalWebhookRequest: ApprovalWebhookRequest, completion: @escaping (_ data: ApprovalWebhookResult?, _ error: Error?) -> Void)
```

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let approvalWebhookRequest = ApprovalWebhookRequest(approvalId: "approvalId_example", decision: "decision_example", comment: "comment_example") // ApprovalWebhookRequest | 

// Approve or reject an approval via webhook
WebhookTriggersAPI.respondToApprovalViaWebhook(approvalWebhookRequest: approvalWebhookRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approvalWebhookRequest** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md) |  | 

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **triggerWebhook**
```swift
    open class func triggerWebhook(webhookId: String, requestBody: [String: AnyCodable]? = nil, completion: @escaping (_ data: WebhookTriggerResponse?, _ error: Error?) -> Void)
```

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let webhookId = "webhookId_example" // String | The webhook id.
let requestBody = "TODO" // [String: AnyCodable] |  (optional)

// Trigger a workflow via its webhook
WebhookTriggersAPI.triggerWebhook(webhookId: webhookId, requestBody: requestBody) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String** | The webhook id. | 
 **requestBody** | [**[String: AnyCodable]**](AnyCodable.md) |  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **triggerWebhookLegacy**
```swift
    open class func triggerWebhookLegacy(webhookId: String, requestBody: [String: AnyCodable]? = nil, completion: @escaping (_ data: WebhookTriggerResponse?, _ error: Error?) -> Void)
```

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let webhookId = "webhookId_example" // String | The webhook id.
let requestBody = "TODO" // [String: AnyCodable] |  (optional)

// Trigger a workflow via its webhook (legacy URL)
WebhookTriggersAPI.triggerWebhookLegacy(webhookId: webhookId, requestBody: requestBody) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String** | The webhook id. | 
 **requestBody** | [**[String: AnyCodable]**](AnyCodable.md) |  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

