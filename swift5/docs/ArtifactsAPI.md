# ArtifactsAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getExecutionArtifact**](ArtifactsAPI.md#getexecutionartifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact&#39;s metadata
[**listExecutionArtifacts**](ArtifactsAPI.md#listexecutionartifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution


# **getExecutionArtifact**
```swift
    open class func getExecutionArtifact(id: String, aid: String, completion: @escaping (_ data: ArtifactDto?, _ error: Error?) -> Void)
```

Get a single artifact's metadata

Returns metadata for one artifact.  **Required scope:** `ARTIFACT_READ`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let id = "id_example" // String | The execution id.
let aid = "aid_example" // String | The artifact id.

// Get a single artifact's metadata
ArtifactsAPI.getExecutionArtifact(id: id, aid: aid) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The execution id. | 
 **aid** | **String** | The artifact id. | 

### Return type

[**ArtifactDto**](ArtifactDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutionArtifacts**
```swift
    open class func listExecutionArtifacts(id: String, completion: @escaping (_ data: ArtifactListEnvelope?, _ error: Error?) -> Void)
```

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the `downloadUrl` on each artifact to fetch its content.  **Required scope:** `ARTIFACT_READ`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let id = "id_example" // String | The execution id.

// List artifacts produced by an execution
ArtifactsAPI.listExecutionArtifacts(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The execution id. | 

### Return type

[**ArtifactListEnvelope**](ArtifactListEnvelope.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

