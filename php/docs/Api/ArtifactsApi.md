# OpenAPI\Client\ArtifactsApi

Read metadata for artifacts produced by an execution.

All URIs are relative to https://braidrun.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getExecutionArtifact()**](ArtifactsApi.md#getExecutionArtifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact&#39;s metadata |
| [**listExecutionArtifacts()**](ArtifactsApi.md#listExecutionArtifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution |


## `getExecutionArtifact()`

```php
getExecutionArtifact($id, $aid): \OpenAPI\Client\Model\ArtifactDto
```

Get a single artifact's metadata

Returns metadata for one artifact.  **Required scope:** `ARTIFACT_READ`.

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


$apiInstance = new OpenAPI\Client\Api\ArtifactsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The execution id.
$aid = 'aid_example'; // string | The artifact id.

try {
    $result = $apiInstance->getExecutionArtifact($id, $aid);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ArtifactsApi->getExecutionArtifact: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The execution id. | |
| **aid** | **string**| The artifact id. | |

### Return type

[**\OpenAPI\Client\Model\ArtifactDto**](../Model/ArtifactDto.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listExecutionArtifacts()`

```php
listExecutionArtifacts($id): \OpenAPI\Client\Model\ArtifactListEnvelope
```

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the `downloadUrl` on each artifact to fetch its content.  **Required scope:** `ARTIFACT_READ`.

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


$apiInstance = new OpenAPI\Client\Api\ArtifactsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The execution id.

try {
    $result = $apiInstance->listExecutionArtifacts($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ArtifactsApi->listExecutionArtifacts: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The execution id. | |

### Return type

[**\OpenAPI\Client\Model\ArtifactListEnvelope**](../Model/ArtifactListEnvelope.md)

### Authorization

[ApiKeyHeader](../../README.md#ApiKeyHeader), [ApiKeyAuth](../../README.md#ApiKeyAuth), [ApiKeyQuery](../../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
