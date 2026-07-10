# BraidrunSdk.ExecutionsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancelExecution**](ExecutionsApi.md#cancelExecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution
[**getExecution**](ExecutionsApi.md#getExecution) | **GET** /api/v1/executions/{id} | Get execution status
[**getExecutionResult**](ExecutionsApi.md#getExecutionResult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution
[**listExecutions**](ExecutionsApi.md#listExecutions) | **GET** /api/v1/executions | List executions



## cancelExecution

> CancelExecutionResponse cancelExecution(id)

Cancel a running execution

Requests cancellation of a running execution. Returns &#x60;404&#x60; if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** &#x60;EXECUTION_CANCEL&#x60;. 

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

let apiInstance = new BraidrunSdk.ExecutionsApi();
let id = "id_example"; // String | The execution id.
apiInstance.cancelExecution(id, (error, data, response) => {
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

[**CancelExecutionResponse**](CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## getExecution

> ExecutionStatus getExecution(id)

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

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

let apiInstance = new BraidrunSdk.ExecutionsApi();
let id = "id_example"; // String | The execution id.
apiInstance.getExecution(id, (error, data, response) => {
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

[**ExecutionStatus**](ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## getExecutionResult

> ExecutionResult getExecutionResult(id)

Get the final result of an execution

Returns the execution&#39;s step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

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

let apiInstance = new BraidrunSdk.ExecutionsApi();
let id = "id_example"; // String | The execution id.
apiInstance.getExecutionResult(id, (error, data, response) => {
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

[**ExecutionResult**](ExecutionResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## listExecutions

> PaginatedExecutions listExecutions(opts)

List executions

Returns a page of executions owned by / accessible to the API key&#39;s owner, most recent first.  **Required scope:** &#x60;EXECUTION_READ&#x60;. 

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

let apiInstance = new BraidrunSdk.ExecutionsApi();
let opts = {
  'page': 56, // Number | 1-based page number. Omit for the un-paginated response.
  'size': 56, // Number | Page size. Omit for the un-paginated response.
  'workflowId': "workflowId_example", // String | Restrict the list to executions of this workflow.
  'status': new BraidrunSdk.ExecutionStatusEnum() // ExecutionStatusEnum | Restrict the list to executions with this status.
};
apiInstance.listExecutions(opts, (error, data, response) => {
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
 **page** | **Number**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Number**| Page size. Omit for the un-paginated response. | [optional] 
 **workflowId** | **String**| Restrict the list to executions of this workflow. | [optional] 
 **status** | [**ExecutionStatusEnum**](.md)| Restrict the list to executions with this status. | [optional] 

### Return type

[**PaginatedExecutions**](PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

