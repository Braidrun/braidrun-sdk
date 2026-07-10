# OpenAPI\Client\ExecutionsApi

Read execution status/results and cancel running executions.

All URIs are relative to https://braidrun.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**cancelExecution()**](ExecutionsApi.md#cancelExecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution |
| [**getExecution()**](ExecutionsApi.md#getExecution) | **GET** /api/v1/executions/{id} | Get execution status |
| [**getExecutionResult()**](ExecutionsApi.md#getExecutionResult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution |
| [**listExecutions()**](ExecutionsApi.md#listExecutions) | **GET** /api/v1/executions | List executions |


## `cancelExecution()`

```php
cancelExecution($id): \OpenAPI\Client\Model\CancelExecutionResponse
```

Cancel a running execution

Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`.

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


$apiInstance = new OpenAPI\Client\Api\ExecutionsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The execution id.

try {
    $result = $apiInstance->cancelExecution($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ExecutionsApi->cancelExecution: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The execution id. | |

### Return type

[**\OpenAPI\Client\Model\CancelExecutionResponse**](../Model/CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getExecution()`

```php
getExecution($id): \OpenAPI\Client\Model\ExecutionStatus
```

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`.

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


$apiInstance = new OpenAPI\Client\Api\ExecutionsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The execution id.

try {
    $result = $apiInstance->getExecution($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ExecutionsApi->getExecution: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The execution id. | |

### Return type

[**\OpenAPI\Client\Model\ExecutionStatus**](../Model/ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getExecutionResult()`

```php
getExecutionResult($id): \OpenAPI\Client\Model\ExecutionResult
```

Get the final result of an execution

Returns the execution's step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`.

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


$apiInstance = new OpenAPI\Client\Api\ExecutionsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The execution id.

try {
    $result = $apiInstance->getExecutionResult($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ExecutionsApi->getExecutionResult: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The execution id. | |

### Return type

[**\OpenAPI\Client\Model\ExecutionResult**](../Model/ExecutionResult.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listExecutions()`

```php
listExecutions($page, $size, $workflow_id, $status): \OpenAPI\Client\Model\PaginatedExecutions
```

List executions

Returns a page of executions owned by / accessible to the API key's owner, most recent first.  **Required scope:** `EXECUTION_READ`.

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


$apiInstance = new OpenAPI\Client\Api\ExecutionsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$page = 56; // int | 1-based page number. Omit for the un-paginated response.
$size = 56; // int | Page size. Omit for the un-paginated response.
$workflow_id = 'workflow_id_example'; // string | Restrict the list to executions of this workflow.
$status = new \OpenAPI\Client\Model\\OpenAPI\Client\Model\ExecutionStatusEnum(); // \OpenAPI\Client\Model\ExecutionStatusEnum | Restrict the list to executions with this status.

try {
    $result = $apiInstance->listExecutions($page, $size, $workflow_id, $status);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ExecutionsApi->listExecutions: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **int**| Page size. Omit for the un-paginated response. | [optional] |
| **workflow_id** | **string**| Restrict the list to executions of this workflow. | [optional] |
| **status** | [**\OpenAPI\Client\Model\ExecutionStatusEnum**](../Model/.md)| Restrict the list to executions with this status. | [optional] |

### Return type

[**\OpenAPI\Client\Model\PaginatedExecutions**](../Model/PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
