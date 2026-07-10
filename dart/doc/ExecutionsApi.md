# braidrun_sdk.api.ExecutionsApi

## Load the API package
```dart
import 'package:braidrun_sdk/api.dart';
```

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancelExecution**](ExecutionsApi.md#cancelexecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution
[**getExecution**](ExecutionsApi.md#getexecution) | **GET** /api/v1/executions/{id} | Get execution status
[**getExecutionResult**](ExecutionsApi.md#getexecutionresult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution
[**listExecutions**](ExecutionsApi.md#listexecutions) | **GET** /api/v1/executions | List executions


# **cancelExecution**
> CancelExecutionResponse cancelExecution(id)

Cancel a running execution

Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`. 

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

final api_instance = ExecutionsApi();
final id = id_example; // String | The execution id.

try {
    final result = api_instance.cancelExecution(id);
    print(result);
} catch (e) {
    print('Exception when calling ExecutionsApi->cancelExecution: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The execution id. | 

### Return type

[**CancelExecutionResponse**](CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getExecution**
> ExecutionStatus getExecution(id)

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`. 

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

final api_instance = ExecutionsApi();
final id = id_example; // String | The execution id.

try {
    final result = api_instance.getExecution(id);
    print(result);
} catch (e) {
    print('Exception when calling ExecutionsApi->getExecution: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The execution id. | 

### Return type

[**ExecutionStatus**](ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getExecutionResult**
> ExecutionResult getExecutionResult(id)

Get the final result of an execution

Returns the execution's step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`. 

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

final api_instance = ExecutionsApi();
final id = id_example; // String | The execution id.

try {
    final result = api_instance.getExecutionResult(id);
    print(result);
} catch (e) {
    print('Exception when calling ExecutionsApi->getExecutionResult: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The execution id. | 

### Return type

[**ExecutionResult**](ExecutionResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutions**
> PaginatedExecutions listExecutions(page, size, workflowId, status)

List executions

Returns a page of executions owned by / accessible to the API key's owner, most recent first.  **Required scope:** `EXECUTION_READ`. 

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

final api_instance = ExecutionsApi();
final page = 56; // int | 1-based page number. Omit for the un-paginated response.
final size = 56; // int | Page size. Omit for the un-paginated response.
final workflowId = workflowId_example; // String | Restrict the list to executions of this workflow.
final status = ; // ExecutionStatusEnum | Restrict the list to executions with this status.

try {
    final result = api_instance.listExecutions(page, size, workflowId, status);
    print(result);
} catch (e) {
    print('Exception when calling ExecutionsApi->listExecutions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 
 **workflowId** | **String**| Restrict the list to executions of this workflow. | [optional] 
 **status** | [**ExecutionStatusEnum**](.md)| Restrict the list to executions with this status. | [optional] 

### Return type

[**PaginatedExecutions**](PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

