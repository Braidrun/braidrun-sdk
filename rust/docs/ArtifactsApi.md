# \ArtifactsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_execution_artifact**](ArtifactsApi.md#get_execution_artifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact's metadata
[**list_execution_artifacts**](ArtifactsApi.md#list_execution_artifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution



## get_execution_artifact

> models::ArtifactDto get_execution_artifact(id, aid)
Get a single artifact's metadata

Returns metadata for one artifact.  **Required scope:** `ARTIFACT_READ`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The execution id. | [required] |
**aid** | **String** | The artifact id. | [required] |

### Return type

[**models::ArtifactDto**](ArtifactDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_execution_artifacts

> models::ArtifactListEnvelope list_execution_artifacts(id)
List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the `downloadUrl` on each artifact to fetch its content.  **Required scope:** `ARTIFACT_READ`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The execution id. | [required] |

### Return type

[**models::ArtifactListEnvelope**](ArtifactListEnvelope.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

