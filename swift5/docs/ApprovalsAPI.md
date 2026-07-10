# ApprovalsAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**approveApproval**](ApprovalsAPI.md#approveapproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval
[**getApproval**](ApprovalsAPI.md#getapproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval
[**listApprovals**](ApprovalsAPI.md#listapprovals) | **GET** /api/v1/approvals | List approvals
[**listExecutionApprovals**](ApprovalsAPI.md#listexecutionapprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution
[**rejectApproval**](ApprovalsAPI.md#rejectapproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval


# **approveApproval**
```swift
    open class func approveApproval(approvalId: String, approvalDecisionRequest: ApprovalDecisionRequest? = nil, completion: @escaping (_ data: ApprovalRecord?, _ error: Error?) -> Void)
```

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let approvalId = "approvalId_example" // String | The approval id.
let approvalDecisionRequest = ApprovalDecisionRequest(comment: "comment_example", editedItems: "TODO") // ApprovalDecisionRequest |  (optional)

// Approve an approval
ApprovalsAPI.approveApproval(approvalId: approvalId, approvalDecisionRequest: approvalDecisionRequest) { (response, error) in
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
 **approvalId** | **String** | The approval id. | 
 **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | [optional] 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getApproval**
```swift
    open class func getApproval(approvalId: String, completion: @escaping (_ data: ApprovalRecord?, _ error: Error?) -> Void)
```

Get a single approval

Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let approvalId = "approvalId_example" // String | The approval id.

// Get a single approval
ApprovalsAPI.getApproval(approvalId: approvalId) { (response, error) in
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
 **approvalId** | **String** | The approval id. | 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listApprovals**
```swift
    open class func listApprovals(status: ApprovalStatusEnum? = nil, page: Int? = nil, size: Int? = nil, completion: @escaping (_ data: ApprovalListResponse?, _ error: Error?) -> Void)
```

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let status = ApprovalStatusEnum() // ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`). (optional)
let page = 987 // Int | 1-based page number. Omit for the un-paginated response. (optional)
let size = 987 // Int | Page size. Omit for the un-paginated response. (optional)

// List approvals
ApprovalsAPI.listApprovals(status: status, page: page, size: size) { (response, error) in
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
 **status** | [**ApprovalStatusEnum**](.md) | Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional] 
 **page** | **Int** | 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Int** | Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutionApprovals**
```swift
    open class func listExecutionApprovals(executionId: String, page: Int? = nil, size: Int? = nil, completion: @escaping (_ data: ApprovalListResponse?, _ error: Error?) -> Void)
```

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let executionId = "executionId_example" // String | The execution whose approvals should be listed.
let page = 987 // Int | 1-based page number. Omit for the un-paginated response. (optional)
let size = 987 // Int | Page size. Omit for the un-paginated response. (optional)

// List approvals for one execution
ApprovalsAPI.listExecutionApprovals(executionId: executionId, page: page, size: size) { (response, error) in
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
 **executionId** | **String** | The execution whose approvals should be listed. | 
 **page** | **Int** | 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Int** | Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectApproval**
```swift
    open class func rejectApproval(approvalId: String, approvalDecisionRequest: ApprovalDecisionRequest? = nil, completion: @escaping (_ data: ApprovalRecord?, _ error: Error?) -> Void)
```

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let approvalId = "approvalId_example" // String | The approval id.
let approvalDecisionRequest = ApprovalDecisionRequest(comment: "comment_example", editedItems: "TODO") // ApprovalDecisionRequest |  (optional)

// Reject an approval
ApprovalsAPI.rejectApproval(approvalId: approvalId, approvalDecisionRequest: approvalDecisionRequest) { (response, error) in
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
 **approvalId** | **String** | The approval id. | 
 **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | [optional] 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

