# \ApprovalsAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ApproveApproval**](ApprovalsAPI.md#ApproveApproval) | **Post** /api/v1/approvals/{approvalId}/approve | Approve an approval
[**GetApproval**](ApprovalsAPI.md#GetApproval) | **Get** /api/v1/approvals/{approvalId} | Get a single approval
[**ListApprovals**](ApprovalsAPI.md#ListApprovals) | **Get** /api/v1/approvals | List approvals
[**ListExecutionApprovals**](ApprovalsAPI.md#ListExecutionApprovals) | **Get** /api/v1/approvals/execution/{executionId} | List approvals for one execution
[**RejectApproval**](ApprovalsAPI.md#RejectApproval) | **Post** /api/v1/approvals/{approvalId}/reject | Reject an approval



## ApproveApproval

> ApprovalRecord ApproveApproval(ctx, approvalId).ApprovalDecisionRequest(approvalDecisionRequest).Execute()

Approve an approval



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	approvalId := "approvalId_example" // string | The approval id.
	approvalDecisionRequest := *openapiclient.NewApprovalDecisionRequest() // ApprovalDecisionRequest |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ApprovalsAPI.ApproveApproval(context.Background(), approvalId).ApprovalDecisionRequest(approvalDecisionRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ApprovalsAPI.ApproveApproval``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ApproveApproval`: ApprovalRecord
	fmt.Fprintf(os.Stdout, "Response from `ApprovalsAPI.ApproveApproval`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**approvalId** | **string** | The approval id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiApproveApprovalRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetApproval

> ApprovalRecord GetApproval(ctx, approvalId).Execute()

Get a single approval



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	approvalId := "approvalId_example" // string | The approval id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ApprovalsAPI.GetApproval(context.Background(), approvalId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ApprovalsAPI.GetApproval``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `GetApproval`: ApprovalRecord
	fmt.Fprintf(os.Stdout, "Response from `ApprovalsAPI.GetApproval`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**approvalId** | **string** | The approval id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiGetApprovalRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListApprovals

> ApprovalListResponse ListApprovals(ctx).Status(status).Page(page).Size(size).Execute()

List approvals



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	status := openapiclient.ApprovalStatusEnum("PENDING") // ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`). (optional)
	page := int32(56) // int32 | 1-based page number. Omit for the un-paginated response. (optional)
	size := int32(56) // int32 | Page size. Omit for the un-paginated response. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ApprovalsAPI.ListApprovals(context.Background()).Status(status).Page(page).Size(size).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ApprovalsAPI.ListApprovals``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListApprovals`: ApprovalListResponse
	fmt.Fprintf(os.Stdout, "Response from `ApprovalsAPI.ListApprovals`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiListApprovalsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**ApprovalStatusEnum**](ApprovalStatusEnum.md) | Filter by approval status (e.g. &#x60;PENDING&#x60;). | 
 **page** | **int32** | 1-based page number. Omit for the un-paginated response. | 
 **size** | **int32** | Page size. Omit for the un-paginated response. | 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListExecutionApprovals

> ApprovalListResponse ListExecutionApprovals(ctx, executionId).Page(page).Size(size).Execute()

List approvals for one execution



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	executionId := "executionId_example" // string | The execution whose approvals should be listed.
	page := int32(56) // int32 | 1-based page number. Omit for the un-paginated response. (optional)
	size := int32(56) // int32 | Page size. Omit for the un-paginated response. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ApprovalsAPI.ListExecutionApprovals(context.Background(), executionId).Page(page).Size(size).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ApprovalsAPI.ListExecutionApprovals``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListExecutionApprovals`: ApprovalListResponse
	fmt.Fprintf(os.Stdout, "Response from `ApprovalsAPI.ListExecutionApprovals`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**executionId** | **string** | The execution whose approvals should be listed. | 

### Other Parameters

Other parameters are passed through a pointer to a apiListExecutionApprovalsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **page** | **int32** | 1-based page number. Omit for the un-paginated response. | 
 **size** | **int32** | Page size. Omit for the un-paginated response. | 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RejectApproval

> ApprovalRecord RejectApproval(ctx, approvalId).ApprovalDecisionRequest(approvalDecisionRequest).Execute()

Reject an approval



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	approvalId := "approvalId_example" // string | The approval id.
	approvalDecisionRequest := *openapiclient.NewApprovalDecisionRequest() // ApprovalDecisionRequest |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ApprovalsAPI.RejectApproval(context.Background(), approvalId).ApprovalDecisionRequest(approvalDecisionRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ApprovalsAPI.RejectApproval``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RejectApproval`: ApprovalRecord
	fmt.Fprintf(os.Stdout, "Response from `ApprovalsAPI.RejectApproval`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**approvalId** | **string** | The approval id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiRejectApprovalRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

