# braidrun_sdk.api.WorkflowsApi

## Load the API package
```dart
import 'package:braidrun_sdk/api.dart';
```

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**executeWorkflow**](WorkflowsApi.md#executeworkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution
[**getWorkflow**](WorkflowsApi.md#getworkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition
[**listWorkflows**](WorkflowsApi.md#listworkflows) | **GET** /api/v1/workflows | List the caller's workflows


# **executeWorkflow**
> ExecutionResponse executeWorkflow(id, executeWorkflowRequest)

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`. 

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

final api_instance = WorkflowsApi();
final id = id_example; // String | The workflow id.
final executeWorkflowRequest = ExecuteWorkflowRequest(); // ExecuteWorkflowRequest | 

try {
    final result = api_instance.executeWorkflow(id, executeWorkflowRequest);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->executeWorkflow: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The workflow id. | 
 **executeWorkflowRequest** | [**ExecuteWorkflowRequest**](ExecuteWorkflowRequest.md)|  | [optional] 

### Return type

[**ExecutionResponse**](ExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWorkflow**
> WorkflowDto getWorkflow(id)

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`. 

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

final api_instance = WorkflowsApi();
final id = id_example; // String | The workflow id.

try {
    final result = api_instance.getWorkflow(id);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->getWorkflow: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The workflow id. | 

### Return type

[**WorkflowDto**](WorkflowDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWorkflows**
> ListWorkflows200Response listWorkflows(page, size)

List the caller's workflows

Returns every workflow visible to the API key's owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`. 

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

final api_instance = WorkflowsApi();
final page = 56; // int | 1-based page number. Omit for the un-paginated response.
final size = 56; // int | Page size. Omit for the un-paginated response.

try {
    final result = api_instance.listWorkflows(page, size);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->listWorkflows: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWorkflows200Response**](ListWorkflows200Response.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

