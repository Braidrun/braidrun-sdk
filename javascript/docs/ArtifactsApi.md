# BraidrunSdk.ArtifactsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getExecutionArtifact**](ArtifactsApi.md#getExecutionArtifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact&#39;s metadata
[**listExecutionArtifacts**](ArtifactsApi.md#listExecutionArtifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution



## getExecutionArtifact

> ArtifactDto getExecutionArtifact(id, aid)

Get a single artifact&#39;s metadata

Returns metadata for one artifact.  **Required scope:** &#x60;ARTIFACT_READ&#x60;. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure API key authorization: ApiKeyHeader
let ApiKeyHeader = defaultClient.authentications['ApiKeyHeader'];
ApiKeyHeader.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyHeader.apiKeyPrefix = 'Token';
// Configure Bearer (dyk_<id>_<secret>) access token for authorization: ApiKeyAuth
let ApiKeyAuth = defaultClient.authentications['ApiKeyAuth'];
ApiKeyAuth.accessToken = "YOUR ACCESS TOKEN"
// Configure API key authorization: ApiKeyQuery
let ApiKeyQuery = defaultClient.authentications['ApiKeyQuery'];
ApiKeyQuery.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyQuery.apiKeyPrefix = 'Token';

let apiInstance = new BraidrunSdk.ArtifactsApi();
let id = "id_example"; // String | The execution id.
let aid = "aid_example"; // String | The artifact id.
apiInstance.getExecutionArtifact(id, aid, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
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


## listExecutionArtifacts

> ArtifactListEnvelope listExecutionArtifacts(id)

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the &#x60;downloadUrl&#x60; on each artifact to fetch its content.  **Required scope:** &#x60;ARTIFACT_READ&#x60;. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure API key authorization: ApiKeyHeader
let ApiKeyHeader = defaultClient.authentications['ApiKeyHeader'];
ApiKeyHeader.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyHeader.apiKeyPrefix = 'Token';
// Configure Bearer (dyk_<id>_<secret>) access token for authorization: ApiKeyAuth
let ApiKeyAuth = defaultClient.authentications['ApiKeyAuth'];
ApiKeyAuth.accessToken = "YOUR ACCESS TOKEN"
// Configure API key authorization: ApiKeyQuery
let ApiKeyQuery = defaultClient.authentications['ApiKeyQuery'];
ApiKeyQuery.apiKey = 'YOUR API KEY';
// Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
//ApiKeyQuery.apiKeyPrefix = 'Token';

let apiInstance = new BraidrunSdk.ArtifactsApi();
let id = "id_example"; // String | The execution id.
apiInstance.listExecutionArtifacts(id, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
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

