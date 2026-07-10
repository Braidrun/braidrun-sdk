# OpenAPI\Client\WebhookManagementApi



All URIs are relative to https://braidrun.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**createWebhook()**](WebhookManagementApi.md#createWebhook) | **POST** /api/webhooks | Create a webhook |
| [**deleteWebhook()**](WebhookManagementApi.md#deleteWebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook |
| [**getWebhook()**](WebhookManagementApi.md#getWebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id |
| [**getWebhookStats()**](WebhookManagementApi.md#getWebhookStats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook |
| [**listWebhooks()**](WebhookManagementApi.md#listWebhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks |
| [**listWorkflowWebhooks()**](WebhookManagementApi.md#listWorkflowWebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks |
| [**updateWebhook()**](WebhookManagementApi.md#updateWebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook |


## `createWebhook()`

```php
createWebhook($create_webhook_request): \OpenAPI\Client\Model\WebhookRegistration
```

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`).

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: SessionAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new OpenAPI\Client\Api\WebhookManagementApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$create_webhook_request = new \OpenAPI\Client\Model\CreateWebhookRequest(); // \OpenAPI\Client\Model\CreateWebhookRequest

try {
    $result = $apiInstance->createWebhook($create_webhook_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookManagementApi->createWebhook: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **create_webhook_request** | [**\OpenAPI\Client\Model\CreateWebhookRequest**](../Model/CreateWebhookRequest.md)|  | |

### Return type

[**\OpenAPI\Client\Model\WebhookRegistration**](../Model/WebhookRegistration.md)

### Authorization

[SessionAuth](../../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `deleteWebhook()`

```php
deleteWebhook($webhook_id)
```

Delete a webhook

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: SessionAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new OpenAPI\Client\Api\WebhookManagementApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhook_id = 'webhook_id_example'; // string | The webhook id.

try {
    $apiInstance->deleteWebhook($webhook_id);
} catch (Exception $e) {
    echo 'Exception when calling WebhookManagementApi->deleteWebhook: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhook_id** | **string**| The webhook id. | |

### Return type

void (empty response body)

### Authorization

[SessionAuth](../../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getWebhook()`

```php
getWebhook($webhook_id): \OpenAPI\Client\Model\WebhookRegistration
```

Get a webhook by id

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: SessionAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new OpenAPI\Client\Api\WebhookManagementApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhook_id = 'webhook_id_example'; // string | The webhook id.

try {
    $result = $apiInstance->getWebhook($webhook_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookManagementApi->getWebhook: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhook_id** | **string**| The webhook id. | |

### Return type

[**\OpenAPI\Client\Model\WebhookRegistration**](../Model/WebhookRegistration.md)

### Authorization

[SessionAuth](../../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getWebhookStats()`

```php
getWebhookStats($webhook_id, $range, $granularity): \OpenAPI\Client\Model\WebhookStatsResponse
```

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: SessionAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new OpenAPI\Client\Api\WebhookManagementApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhook_id = 'webhook_id_example'; // string | The webhook id.
$range = '7d'; // string | Time window to report over. Defaults to `7d`.
$granularity = 'granularity_example'; // string | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise.

try {
    $result = $apiInstance->getWebhookStats($webhook_id, $range, $granularity);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookManagementApi->getWebhookStats: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhook_id** | **string**| The webhook id. | |
| **range** | **string**| Time window to report over. Defaults to &#x60;7d&#x60;. | [optional] [default to &#39;7d&#39;] |
| **granularity** | **string**| Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise. | [optional] |

### Return type

[**\OpenAPI\Client\Model\WebhookStatsResponse**](../Model/WebhookStatsResponse.md)

### Authorization

[SessionAuth](../../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listWebhooks()`

```php
listWebhooks($page, $size): \OpenAPI\Client\Model\ListWebhooks200Response
```

List the caller's webhooks

Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: SessionAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new OpenAPI\Client\Api\WebhookManagementApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$page = 56; // int | 1-based page number. Omit for the un-paginated response.
$size = 56; // int | Page size. Omit for the un-paginated response.

try {
    $result = $apiInstance->listWebhooks($page, $size);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookManagementApi->listWebhooks: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**\OpenAPI\Client\Model\ListWebhooks200Response**](../Model/ListWebhooks200Response.md)

### Authorization

[SessionAuth](../../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listWorkflowWebhooks()`

```php
listWorkflowWebhooks($workflow_id, $page, $size): \OpenAPI\Client\Model\ListWebhooks200Response
```

List a workflow's webhooks

Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: SessionAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new OpenAPI\Client\Api\WebhookManagementApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$workflow_id = 'workflow_id_example'; // string | The workflow id.
$page = 56; // int | 1-based page number. Omit for the un-paginated response.
$size = 56; // int | Page size. Omit for the un-paginated response.

try {
    $result = $apiInstance->listWorkflowWebhooks($workflow_id, $page, $size);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookManagementApi->listWorkflowWebhooks: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **workflow_id** | **string**| The workflow id. | |
| **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**\OpenAPI\Client\Model\ListWebhooks200Response**](../Model/ListWebhooks200Response.md)

### Authorization

[SessionAuth](../../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `updateWebhook()`

```php
updateWebhook($webhook_id, $update_webhook_request): \OpenAPI\Client\Model\WebhookRegistration
```

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: SessionAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new OpenAPI\Client\Api\WebhookManagementApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhook_id = 'webhook_id_example'; // string | The webhook id.
$update_webhook_request = new \OpenAPI\Client\Model\UpdateWebhookRequest(); // \OpenAPI\Client\Model\UpdateWebhookRequest

try {
    $result = $apiInstance->updateWebhook($webhook_id, $update_webhook_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhookManagementApi->updateWebhook: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhook_id** | **string**| The webhook id. | |
| **update_webhook_request** | [**\OpenAPI\Client\Model\UpdateWebhookRequest**](../Model/UpdateWebhookRequest.md)|  | |

### Return type

[**\OpenAPI\Client\Model\WebhookRegistration**](../Model/WebhookRegistration.md)

### Authorization

[SessionAuth](../../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
