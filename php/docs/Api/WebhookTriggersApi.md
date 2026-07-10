# OpenAPI\Client\WebhookTriggersApi



All URIs are relative to https://braidrun.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**respondToApprovalViaLink()**](WebhookTriggersApi.md#respondToApprovalViaLink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML) |
| [**respondToApprovalViaWebhook()**](WebhookTriggersApi.md#respondToApprovalViaWebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook |
| [**triggerWebhook()**](WebhookTriggersApi.md#triggerWebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook |
| [**triggerWebhookLegacy()**](WebhookTriggersApi.md#triggerWebhookLegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL) |


## `respondToApprovalViaLink()`

```php
respondToApprovalViaLink($approval_id, $decision, $confirm, $comment): string
```

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: ApiKeyHeader
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('X-API-Key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-API-Key', 'Bearer');

// Configure Bearer (dyk_<id>_<secret>) authorization: ApiKeyAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');

// Configure API key authorization: ApiKeyQuery
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('api_key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('api_key', 'Bearer');


$apiInstance = new OpenAPI\Client\Api\WebhookTriggersApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$approval_id = 'approval_id_example'; // string | The approval id.
$decision = 'decision_example'; // string | The decision to record.
$confirm = 'confirm_example'; // string | Set to `1` to actually record the decision.
$comment = 'comment_example'; // string | Optional comment to attach to the decision.

try {
    $result = $apiInstance->respondToApprovalViaLink($approval_id, $decision, $confirm, $comment);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookTriggersApi->respondToApprovalViaLink: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approval_id** | **string**| The approval id. | |
| **decision** | **string**| The decision to record. | |
| **confirm** | **string**| Set to &#x60;1&#x60; to actually record the decision. | [optional] |
| **comment** | **string**| Optional comment to attach to the decision. | [optional] |

### Return type

**string**

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `text/html`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `respondToApprovalViaWebhook()`

```php
respondToApprovalViaWebhook($approval_webhook_request): \OpenAPI\Client\Model\ApprovalWebhookResult
```

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: ApiKeyHeader
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('X-API-Key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-API-Key', 'Bearer');

// Configure Bearer (dyk_<id>_<secret>) authorization: ApiKeyAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');

// Configure API key authorization: ApiKeyQuery
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('api_key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('api_key', 'Bearer');


$apiInstance = new OpenAPI\Client\Api\WebhookTriggersApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$approval_webhook_request = new \OpenAPI\Client\Model\ApprovalWebhookRequest(); // \OpenAPI\Client\Model\ApprovalWebhookRequest

try {
    $result = $apiInstance->respondToApprovalViaWebhook($approval_webhook_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookTriggersApi->respondToApprovalViaWebhook: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approval_webhook_request** | [**\OpenAPI\Client\Model\ApprovalWebhookRequest**](../Model/ApprovalWebhookRequest.md)|  | |

### Return type

[**\OpenAPI\Client\Model\ApprovalWebhookResult**](../Model/ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `triggerWebhook()`

```php
triggerWebhook($webhook_id, $request_body): \OpenAPI\Client\Model\WebhookTriggerResponse
```

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: ApiKeyHeader
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('X-API-Key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-API-Key', 'Bearer');

// Configure API key authorization: WebhookSignature
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('X-Webhook-Signature', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-Webhook-Signature', 'Bearer');

// Configure Bearer (dyk_<id>_<secret>) authorization: ApiKeyAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');

// Configure API key authorization: ApiKeyQuery
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('api_key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('api_key', 'Bearer');


$apiInstance = new OpenAPI\Client\Api\WebhookTriggersApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhook_id = 'webhook_id_example'; // string | The webhook id.
$request_body = NULL; // array<string,mixed>

try {
    $result = $apiInstance->triggerWebhook($webhook_id, $request_body);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookTriggersApi->triggerWebhook: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhook_id** | **string**| The webhook id. | |
| **request_body** | [**array<string,mixed>**](../Model/mixed.md)|  | [optional] |

### Return type

[**\OpenAPI\Client\Model\WebhookTriggerResponse**](../Model/WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [WebhookSignature](../../README.md#WebhookSignature), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `triggerWebhookLegacy()`

```php
triggerWebhookLegacy($webhook_id, $request_body): \OpenAPI\Client\Model\WebhookTriggerResponse
```

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: ApiKeyHeader
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('X-API-Key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-API-Key', 'Bearer');

// Configure API key authorization: WebhookSignature
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('X-Webhook-Signature', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-Webhook-Signature', 'Bearer');

// Configure Bearer (dyk_<id>_<secret>) authorization: ApiKeyAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');

// Configure API key authorization: ApiKeyQuery
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('api_key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('api_key', 'Bearer');


$apiInstance = new OpenAPI\Client\Api\WebhookTriggersApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhook_id = 'webhook_id_example'; // string | The webhook id.
$request_body = NULL; // array<string,mixed>

try {
    $result = $apiInstance->triggerWebhookLegacy($webhook_id, $request_body);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookTriggersApi->triggerWebhookLegacy: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhook_id** | **string**| The webhook id. | |
| **request_body** | [**array<string,mixed>**](../Model/mixed.md)|  | [optional] |

### Return type

[**\OpenAPI\Client\Model\WebhookTriggerResponse**](../Model/WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [WebhookSignature](../../README.md#WebhookSignature), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
