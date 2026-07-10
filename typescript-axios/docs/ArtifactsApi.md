# ArtifactsApi

All URIs are relative to *https://braidrun.com*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**getExecutionArtifact**](#getexecutionartifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact\&#39;s metadata|
|[**listExecutionArtifacts**](#listexecutionartifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution|

# **getExecutionArtifact**
> ArtifactDto getExecutionArtifact()

Returns metadata for one artifact.  **Required scope:** `ARTIFACT_READ`. 

### Example

```typescript
import {
    ArtifactsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ArtifactsApi(configuration);

let id: string; //The execution id. (default to undefined)
let aid: string; //The artifact id. (default to undefined)

const { status, data } = await apiInstance.getExecutionArtifact(
    id,
    aid
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | The execution id. | defaults to undefined|
| **aid** | [**string**] | The artifact id. | defaults to undefined|


### Return type

**ArtifactDto**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Artifact found. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutionArtifacts**
> ArtifactListEnvelope listExecutionArtifacts()

Returns metadata for every artifact produced by the execution. Use the `downloadUrl` on each artifact to fetch its content.  **Required scope:** `ARTIFACT_READ`. 

### Example

```typescript
import {
    ArtifactsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ArtifactsApi(configuration);

let id: string; //The execution id. (default to undefined)

const { status, data } = await apiInstance.listExecutionArtifacts(
    id
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | The execution id. | defaults to undefined|


### Return type

**ArtifactListEnvelope**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Artifacts listed successfully. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

