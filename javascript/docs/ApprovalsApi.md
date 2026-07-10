# BraidrunSdk.ApprovalsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**approveApproval**](ApprovalsApi.md#approveApproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval
[**getApproval**](ApprovalsApi.md#getApproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval
[**listApprovals**](ApprovalsApi.md#listApprovals) | **GET** /api/v1/approvals | List approvals
[**listExecutionApprovals**](ApprovalsApi.md#listExecutionApprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution
[**rejectApproval**](ApprovalsApi.md#rejectApproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval



## approveApproval

> ApprovalRecord approveApproval(approvalId, opts)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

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

let apiInstance = new BraidrunSdk.ApprovalsApi();
let approvalId = "approvalId_example"; // String | The approval id.
let opts = {
  'approvalDecisionRequest': new BraidrunSdk.ApprovalDecisionRequest() // ApprovalDecisionRequest | 
};
apiInstance.approveApproval(approvalId, opts, (error, data, response) => {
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
 **approvalId** | **String**| The approval id. | 
 **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## getApproval

> ApprovalRecord getApproval(approvalId)

Get a single approval

Returns one approval with its full &#x60;reviewableGroups[].items&#x60; payload.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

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

let apiInstance = new BraidrunSdk.ApprovalsApi();
let approvalId = "approvalId_example"; // String | The approval id.
apiInstance.getApproval(approvalId, (error, data, response) => {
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
 **approvalId** | **String**| The approval id. | 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## listApprovals

> ApprovalListResponse listApprovals(opts)

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full &#x60;reviewableGroups[].items&#x60;.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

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

let apiInstance = new BraidrunSdk.ApprovalsApi();
let opts = {
  'status': new BraidrunSdk.ApprovalStatusEnum(), // ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`).
  'page': 56, // Number | 1-based page number. Omit for the un-paginated response.
  'size': 56 // Number | Page size. Omit for the un-paginated response.
};
apiInstance.listApprovals(opts, (error, data, response) => {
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
 **status** | [**ApprovalStatusEnum**](.md)| Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional] 
 **page** | **Number**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Number**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## listExecutionApprovals

> ApprovalListResponse listExecutionApprovals(executionId, opts)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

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

let apiInstance = new BraidrunSdk.ApprovalsApi();
let executionId = "executionId_example"; // String | The execution whose approvals should be listed.
let opts = {
  'page': 56, // Number | 1-based page number. Omit for the un-paginated response.
  'size': 56 // Number | Page size. Omit for the un-paginated response.
};
apiInstance.listExecutionApprovals(executionId, opts, (error, data, response) => {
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
 **executionId** | **String**| The execution whose approvals should be listed. | 
 **page** | **Number**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Number**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## rejectApproval

> ApprovalRecord rejectApproval(approvalId, opts)

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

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

let apiInstance = new BraidrunSdk.ApprovalsApi();
let approvalId = "approvalId_example"; // String | The approval id.
let opts = {
  'approvalDecisionRequest': new BraidrunSdk.ApprovalDecisionRequest() // ApprovalDecisionRequest | 
};
apiInstance.rejectApproval(approvalId, opts, (error, data, response) => {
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
 **approvalId** | **String**| The approval id. | 
 **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

