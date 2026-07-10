# ArtifactsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getExecutionArtifact**](ArtifactsApi.md#getexecutionartifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact\&#39;s metadata |
| [**listExecutionArtifacts**](ArtifactsApi.md#listexecutionartifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution |



## getExecutionArtifact

> ArtifactDto getExecutionArtifact(id, aid)

Get a single artifact\&#39;s metadata

Returns metadata for one artifact.  **Required scope:** &#x60;ARTIFACT_READ&#x60;. 

### Example

```ts
import {
  Configuration,
  ArtifactsApi,
} from 'braidrun-sdk';
import type { GetExecutionArtifactRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ArtifactsApi(config);

  const body = {
    // string | The execution id.
    id: id_example,
    // string | The artifact id.
    aid: aid_example,
  } satisfies GetExecutionArtifactRequest;

  try {
    const data = await api.getExecutionArtifact(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `string` | The execution id. | [Defaults to `undefined`] |
| **aid** | `string` | The artifact id. | [Defaults to `undefined`] |

### Return type

[**ArtifactDto**](ArtifactDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Artifact found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listExecutionArtifacts

> ArtifactListEnvelope listExecutionArtifacts(id)

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the &#x60;downloadUrl&#x60; on each artifact to fetch its content.  **Required scope:** &#x60;ARTIFACT_READ&#x60;. 

### Example

```ts
import {
  Configuration,
  ArtifactsApi,
} from 'braidrun-sdk';
import type { ListExecutionArtifactsRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ArtifactsApi(config);

  const body = {
    // string | The execution id.
    id: id_example,
  } satisfies ListExecutionArtifactsRequest;

  try {
    const data = await api.listExecutionArtifacts(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `string` | The execution id. | [Defaults to `undefined`] |

### Return type

[**ArtifactListEnvelope**](ArtifactListEnvelope.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Artifacts listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

