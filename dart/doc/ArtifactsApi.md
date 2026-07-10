# braidrun_sdk.api.ArtifactsApi

## Load the API package
```dart
import 'package:braidrun_sdk/api.dart';
```

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getExecutionArtifact**](ArtifactsApi.md#getexecutionartifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact's metadata
[**listExecutionArtifacts**](ArtifactsApi.md#listexecutionartifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution


# **getExecutionArtifact**
> ArtifactDto getExecutionArtifact(id, aid)

Get a single artifact's metadata

Returns metadata for one artifact.  **Required scope:** `ARTIFACT_READ`. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKeyPrefix = 'Bearer';
// TODO Configure HTTP Bearer authorization: ApiKeyAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken(yourTokenGeneratorFunction);
// TODO Configure API key authorization: ApiKeyQuery
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKeyPrefix = 'Bearer';

final api_instance = ArtifactsApi();
final id = id_example; // String | The execution id.
final aid = aid_example; // String | The artifact id.

try {
    final result = api_instance.getExecutionArtifact(id, aid);
    print(result);
} catch (e) {
    print('Exception when calling ArtifactsApi->getExecutionArtifact: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The execution id. | 
 **aid** | **String**| The artifact id. | 

### Return type

[**ArtifactDto**](ArtifactDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutionArtifacts**
> ArtifactListEnvelope listExecutionArtifacts(id)

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the `downloadUrl` on each artifact to fetch its content.  **Required scope:** `ARTIFACT_READ`. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyHeader').apiKeyPrefix = 'Bearer';
// TODO Configure HTTP Bearer authorization: ApiKeyAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('ApiKeyAuth').setAccessToken(yourTokenGeneratorFunction);
// TODO Configure API key authorization: ApiKeyQuery
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyQuery').apiKeyPrefix = 'Bearer';

final api_instance = ArtifactsApi();
final id = id_example; // String | The execution id.

try {
    final result = api_instance.listExecutionArtifacts(id);
    print(result);
} catch (e) {
    print('Exception when calling ArtifactsApi->listExecutionArtifacts: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The execution id. | 

### Return type

[**ArtifactListEnvelope**](ArtifactListEnvelope.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

