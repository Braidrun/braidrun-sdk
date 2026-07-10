# OpenAPI\Client\ApprovalsApi

Read and respond to &#x60;manual_approval&#x60; steps.

All URIs are relative to https://braidrun.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**approveApproval()**](ApprovalsApi.md#approveApproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval |
| [**getApproval()**](ApprovalsApi.md#getApproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval |
| [**listApprovals()**](ApprovalsApi.md#listApprovals) | **GET** /api/v1/approvals | List approvals |
| [**listExecutionApprovals()**](ApprovalsApi.md#listExecutionApprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution |
| [**rejectApproval()**](ApprovalsApi.md#rejectApproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval |


## `approveApproval()`

```php
approveApproval($approval_id, $approval_decision_request): \OpenAPI\Client\Model\ApprovalRecord
```

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`.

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


$apiInstance = new OpenAPI\Client\Api\ApprovalsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$approval_id = 'approval_id_example'; // string | The approval id.
$approval_decision_request = new \OpenAPI\Client\Model\ApprovalDecisionRequest(); // \OpenAPI\Client\Model\ApprovalDecisionRequest

try {
    $result = $apiInstance->approveApproval($approval_id, $approval_decision_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ApprovalsApi->approveApproval: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approval_id** | **string**| The approval id. | |
| **approval_decision_request** | [**\OpenAPI\Client\Model\ApprovalDecisionRequest**](../Model/ApprovalDecisionRequest.md)|  | [optional] |

### Return type

[**\OpenAPI\Client\Model\ApprovalRecord**](../Model/ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getApproval()`

```php
getApproval($approval_id): \OpenAPI\Client\Model\ApprovalRecord
```

Get a single approval

Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`.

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


$apiInstance = new OpenAPI\Client\Api\ApprovalsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$approval_id = 'approval_id_example'; // string | The approval id.

try {
    $result = $apiInstance->getApproval($approval_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ApprovalsApi->getApproval: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approval_id** | **string**| The approval id. | |

### Return type

[**\OpenAPI\Client\Model\ApprovalRecord**](../Model/ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listApprovals()`

```php
listApprovals($status, $page, $size): \OpenAPI\Client\Model\ApprovalListResponse
```

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`.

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


$apiInstance = new OpenAPI\Client\Api\ApprovalsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$status = new \OpenAPI\Client\Model\\OpenAPI\Client\Model\ApprovalStatusEnum(); // \OpenAPI\Client\Model\ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`).
$page = 56; // int | 1-based page number. Omit for the un-paginated response.
$size = 56; // int | Page size. Omit for the un-paginated response.

try {
    $result = $apiInstance->listApprovals($status, $page, $size);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ApprovalsApi->listApprovals: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **status** | [**\OpenAPI\Client\Model\ApprovalStatusEnum**](../Model/.md)| Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional] |
| **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**\OpenAPI\Client\Model\ApprovalListResponse**](../Model/ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listExecutionApprovals()`

```php
listExecutionApprovals($execution_id, $page, $size): \OpenAPI\Client\Model\ApprovalListResponse
```

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`.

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


$apiInstance = new OpenAPI\Client\Api\ApprovalsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$execution_id = 'execution_id_example'; // string | The execution whose approvals should be listed.
$page = 56; // int | 1-based page number. Omit for the un-paginated response.
$size = 56; // int | Page size. Omit for the un-paginated response.

try {
    $result = $apiInstance->listExecutionApprovals($execution_id, $page, $size);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ApprovalsApi->listExecutionApprovals: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **execution_id** | **string**| The execution whose approvals should be listed. | |
| **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| **size** | **int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**\OpenAPI\Client\Model\ApprovalListResponse**](../Model/ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `rejectApproval()`

```php
rejectApproval($approval_id, $approval_decision_request): \OpenAPI\Client\Model\ApprovalRecord
```

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`.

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


$apiInstance = new OpenAPI\Client\Api\ApprovalsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$approval_id = 'approval_id_example'; // string | The approval id.
$approval_decision_request = new \OpenAPI\Client\Model\ApprovalDecisionRequest(); // \OpenAPI\Client\Model\ApprovalDecisionRequest

try {
    $result = $apiInstance->rejectApproval($approval_id, $approval_decision_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ApprovalsApi->rejectApproval: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approval_id** | **string**| The approval id. | |
| **approval_decision_request** | [**\OpenAPI\Client\Model\ApprovalDecisionRequest**](../Model/ApprovalDecisionRequest.md)|  | [optional] |

### Return type

[**\OpenAPI\Client\Model\ApprovalRecord**](../Model/ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
