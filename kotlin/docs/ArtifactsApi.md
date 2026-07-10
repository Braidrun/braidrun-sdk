# ArtifactsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getExecutionArtifact**](ArtifactsApi.md#getExecutionArtifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact&#39;s metadata |
| [**listExecutionArtifacts**](ArtifactsApi.md#listExecutionArtifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution |


<a id="getExecutionArtifact"></a>
# **getExecutionArtifact**
> ArtifactDto getExecutionArtifact(id, aid)

Get a single artifact&#39;s metadata

Returns metadata for one artifact.  **Required scope:** &#x60;ARTIFACT_READ&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ArtifactsApi()
val id : kotlin.String = id_example // kotlin.String | The execution id.
val aid : kotlin.String = aid_example // kotlin.String | The artifact id.
try {
    val result : ArtifactDto = apiInstance.getExecutionArtifact(id, aid)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ArtifactsApi#getExecutionArtifact")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ArtifactsApi#getExecutionArtifact")
    e.printStackTrace()
}
```

### Parameters
| **id** | **kotlin.String**| The execution id. | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **aid** | **kotlin.String**| The artifact id. | |

### Return type

[**ArtifactDto**](ArtifactDto.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listExecutionArtifacts"></a>
# **listExecutionArtifacts**
> ArtifactListEnvelope listExecutionArtifacts(id)

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the &#x60;downloadUrl&#x60; on each artifact to fetch its content.  **Required scope:** &#x60;ARTIFACT_READ&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ArtifactsApi()
val id : kotlin.String = id_example // kotlin.String | The execution id.
try {
    val result : ArtifactListEnvelope = apiInstance.listExecutionArtifacts(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ArtifactsApi#listExecutionArtifacts")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ArtifactsApi#listExecutionArtifacts")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The execution id. | |

### Return type

[**ArtifactListEnvelope**](ArtifactListEnvelope.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

