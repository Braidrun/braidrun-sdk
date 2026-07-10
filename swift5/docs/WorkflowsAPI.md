# WorkflowsAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**executeWorkflow**](WorkflowsAPI.md#executeworkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution
[**getWorkflow**](WorkflowsAPI.md#getworkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition
[**listWorkflows**](WorkflowsAPI.md#listworkflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows


# **executeWorkflow**
```swift
    open class func executeWorkflow(id: String, executeWorkflowRequest: ExecuteWorkflowRequest? = nil, completion: @escaping (_ data: ExecutionResponse?, _ error: Error?) -> Void)
```

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let id = "id_example" // String | The workflow id.
let executeWorkflowRequest = ExecuteWorkflowRequest(inputs: "TODO", enableMonitoring: false) // ExecuteWorkflowRequest |  (optional)

// Start a workflow execution
WorkflowsAPI.executeWorkflow(id: id, executeWorkflowRequest: executeWorkflowRequest) { (response, error) in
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
 **id** | **String** | The workflow id. | 
 **executeWorkflowRequest** | [**ExecuteWorkflowRequest**](ExecuteWorkflowRequest.md) |  | [optional] 

### Return type

[**ExecutionResponse**](ExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWorkflow**
```swift
    open class func getWorkflow(id: String, completion: @escaping (_ data: WorkflowDto?, _ error: Error?) -> Void)
```

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let id = "id_example" // String | The workflow id.

// Get a single workflow definition
WorkflowsAPI.getWorkflow(id: id) { (response, error) in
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
 **id** | **String** | The workflow id. | 

### Return type

[**WorkflowDto**](WorkflowDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWorkflows**
```swift
    open class func listWorkflows(page: Int? = nil, size: Int? = nil, completion: @escaping (_ data: ListWorkflows200Response?, _ error: Error?) -> Void)
```

List the caller's workflows

Returns every workflow visible to the API key's owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let page = 987 // Int | 1-based page number. Omit for the un-paginated response. (optional)
let size = 987 // Int | Page size. Omit for the un-paginated response. (optional)

// List the caller's workflows
WorkflowsAPI.listWorkflows(page: page, size: size) { (response, error) in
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

### Return type

[**ListWorkflows200Response**](ListWorkflows200Response.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

