# ExecutionsAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancelExecution**](ExecutionsAPI.md#cancelexecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution
[**getExecution**](ExecutionsAPI.md#getexecution) | **GET** /api/v1/executions/{id} | Get execution status
[**getExecutionResult**](ExecutionsAPI.md#getexecutionresult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution
[**listExecutions**](ExecutionsAPI.md#listexecutions) | **GET** /api/v1/executions | List executions


# **cancelExecution**
```swift
    open class func cancelExecution(id: String, completion: @escaping (_ data: CancelExecutionResponse?, _ error: Error?) -> Void)
```

Cancel a running execution

Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let id = "id_example" // String | The execution id.

// Cancel a running execution
ExecutionsAPI.cancelExecution(id: id) { (response, error) in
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

[**CancelExecutionResponse**](CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getExecution**
```swift
    open class func getExecution(id: String, completion: @escaping (_ data: ExecutionStatus?, _ error: Error?) -> Void)
```

Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let id = "id_example" // String | The execution id.

// Get execution status
ExecutionsAPI.getExecution(id: id) { (response, error) in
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

[**ExecutionStatus**](ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getExecutionResult**
```swift
    open class func getExecutionResult(id: String, completion: @escaping (_ data: ExecutionResult?, _ error: Error?) -> Void)
```

Get the final result of an execution

Returns the execution's step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let id = "id_example" // String | The execution id.

// Get the final result of an execution
ExecutionsAPI.getExecutionResult(id: id) { (response, error) in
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

[**ExecutionResult**](ExecutionResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutions**
```swift
    open class func listExecutions(page: Int? = nil, size: Int? = nil, workflowId: String? = nil, status: ExecutionStatusEnum? = nil, completion: @escaping (_ data: PaginatedExecutions?, _ error: Error?) -> Void)
```

List executions

Returns a page of executions owned by / accessible to the API key's owner, most recent first.  **Required scope:** `EXECUTION_READ`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let page = 987 // Int | 1-based page number. Omit for the un-paginated response. (optional)
let size = 987 // Int | Page size. Omit for the un-paginated response. (optional)
let workflowId = "workflowId_example" // String | Restrict the list to executions of this workflow. (optional)
let status = ExecutionStatusEnum() // ExecutionStatusEnum | Restrict the list to executions with this status. (optional)

// List executions
ExecutionsAPI.listExecutions(page: page, size: size, workflowId: workflowId, status: status) { (response, error) in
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
 **page** | **Int** | 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Int** | Page size. Omit for the un-paginated response. | [optional] 
 **workflowId** | **String** | Restrict the list to executions of this workflow. | [optional] 
 **status** | [**ExecutionStatusEnum**](.md) | Restrict the list to executions with this status. | [optional] 

### Return type

[**PaginatedExecutions**](PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

