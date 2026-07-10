# BraidrunSdk.WorkflowsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**executeWorkflow**](WorkflowsApi.md#executeWorkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution
[**getWorkflow**](WorkflowsApi.md#getWorkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition
[**listWorkflows**](WorkflowsApi.md#listWorkflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows



## executeWorkflow

> ExecutionResponse executeWorkflow(id, opts)

Start a workflow execution

Starts a new asynchronous execution of the workflow. The response is returned immediately (&#x60;202 Accepted&#x60;) with an execution id; poll &#x60;GET /api/v1/executions/{id}&#x60; for progress.  **Required scope:** &#x60;WORKFLOW_EXECUTE&#x60;. 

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

let apiInstance = new BraidrunSdk.WorkflowsApi();
let id = "id_example"; // String | The workflow id.
let opts = {
  'executeWorkflowRequest': new BraidrunSdk.ExecuteWorkflowRequest() // ExecuteWorkflowRequest | 
};
apiInstance.executeWorkflow(id, opts, (error, data, response) => {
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
 **id** | **String**| The workflow id. | 
 **executeWorkflowRequest** | [**ExecuteWorkflowRequest**](ExecuteWorkflowRequest.md)|  | [optional] 

### Return type

[**ExecutionResponse**](ExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## getWorkflow

> WorkflowDto getWorkflow(id)

Get a single workflow definition

Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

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

let apiInstance = new BraidrunSdk.WorkflowsApi();
let id = "id_example"; // String | The workflow id.
apiInstance.getWorkflow(id, (error, data, response) => {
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
 **id** | **String**| The workflow id. | 

### Return type

[**WorkflowDto**](WorkflowDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## listWorkflows

> ListWorkflows200Response listWorkflows(opts)

List the caller&#39;s workflows

Returns every workflow visible to the API key&#39;s owner.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a &#x60;WorkflowListEnvelope&#x60;   (&#x60;{ workflows, total }&#x60;). * With &#x60;page&#x60; and/or &#x60;size&#x60; the response is a page envelope   (&#x60;{ items, total, page, size }&#x60;).  **Required scope:** &#x60;WORKFLOW_READ&#x60;. 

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

let apiInstance = new BraidrunSdk.WorkflowsApi();
let opts = {
  'page': 56, // Number | 1-based page number. Omit for the un-paginated response.
  'size': 56 // Number | Page size. Omit for the un-paginated response.
};
apiInstance.listWorkflows(opts, (error, data, response) => {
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

### Return type

[**ListWorkflows200Response**](ListWorkflows200Response.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

