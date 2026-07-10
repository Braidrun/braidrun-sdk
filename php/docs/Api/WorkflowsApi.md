# OpenAPI\Client\WorkflowsApi

List and read workflow definitions, and start executions.

All URIs are relative to https://braidrun.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**executeWorkflow()**](WorkflowsApi.md#executeWorkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution |
| [**getWorkflow()**](WorkflowsApi.md#getWorkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition |
| [**listWorkflows()**](WorkflowsApi.md#listWorkflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows |


## `executeWorkflow()`

```php
executeWorkflow($id, $execute_workflow_request): \OpenAPI\Client\Model\ExecutionResponse
```

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`.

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


$apiInstance = new OpenAPI\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The workflow id.
$execute_workflow_request = new \OpenAPI\Client\Model\ExecuteWorkflowRequest(); // \OpenAPI\Client\Model\ExecuteWorkflowRequest

try {
    $result = $apiInstance->executeWorkflow($id, $execute_workflow_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->executeWorkflow: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The workflow id. | |
| **execute_workflow_request** | [**\OpenAPI\Client\Model\ExecuteWorkflowRequest**](../Model/ExecuteWorkflowRequest.md)|  | [optional] |

### Return type

[**\OpenAPI\Client\Model\ExecutionResponse**](../Model/ExecutionResponse.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getWorkflow()`

```php
getWorkflow($id): \OpenAPI\Client\Model\WorkflowDto
```

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`.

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


$apiInstance = new OpenAPI\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The workflow id.

try {
    $result = $apiInstance->getWorkflow($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->getWorkflow: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The workflow id. | |

### Return type

[**\OpenAPI\Client\Model\WorkflowDto**](../Model/WorkflowDto.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listWorkflows()`

```php
listWorkflows($page, $size): \OpenAPI\Client\Model\ListWorkflows200Response
```

List the caller's workflows

Returns every workflow visible to the API key's owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`.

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


$apiInstance = new OpenAPI\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$page = 56; // int | 1-based page number. Omit for the un-paginated response.
$size = 56; // int | Page size. Omit for the un-paginated response.

try {
    $result = $apiInstance->listWorkflows($page, $size);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->listWorkflows: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**\OpenAPI\Client\Model\ListWorkflows200Response**](../Model/ListWorkflows200Response.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
