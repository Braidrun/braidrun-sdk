# braidrun_sdk.api.ApprovalsApi

## Load the API package
```dart
import 'package:braidrun_sdk/api.dart';
```

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**approveApproval**](ApprovalsApi.md#approveapproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval
[**getApproval**](ApprovalsApi.md#getapproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval
[**listApprovals**](ApprovalsApi.md#listapprovals) | **GET** /api/v1/approvals | List approvals
[**listExecutionApprovals**](ApprovalsApi.md#listexecutionapprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution
[**rejectApproval**](ApprovalsApi.md#rejectapproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval


# **approveApproval**
> ApprovalRecord approveApproval(approvalId, approvalDecisionRequest)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 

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

final api_instance = ApprovalsApi();
final approvalId = approvalId_example; // String | The approval id.
final approvalDecisionRequest = ApprovalDecisionRequest(); // ApprovalDecisionRequest | 

try {
    final result = api_instance.approveApproval(approvalId, approvalDecisionRequest);
    print(result);
} catch (e) {
    print('Exception when calling ApprovalsApi->approveApproval: $e\n');
}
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getApproval**
> ApprovalRecord getApproval(approvalId)

Get a single approval

Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 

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

final api_instance = ApprovalsApi();
final approvalId = approvalId_example; // String | The approval id.

try {
    final result = api_instance.getApproval(approvalId);
    print(result);
} catch (e) {
    print('Exception when calling ApprovalsApi->getApproval: $e\n');
}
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listApprovals**
> ApprovalListResponse listApprovals(status, page, size)

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 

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

final api_instance = ApprovalsApi();
final status = ; // ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`).
final page = 56; // int | 1-based page number. Omit for the un-paginated response.
final size = 56; // int | Page size. Omit for the un-paginated response.

try {
    final result = api_instance.listApprovals(status, page, size);
    print(result);
} catch (e) {
    print('Exception when calling ApprovalsApi->listApprovals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**ApprovalStatusEnum**](.md)| Filter by approval status (e.g. `PENDING`). | [optional] 
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutionApprovals**
> ApprovalListResponse listExecutionApprovals(executionId, page, size)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 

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

final api_instance = ApprovalsApi();
final executionId = executionId_example; // String | The execution whose approvals should be listed.
final page = 56; // int | 1-based page number. Omit for the un-paginated response.
final size = 56; // int | Page size. Omit for the un-paginated response.

try {
    final result = api_instance.listExecutionApprovals(executionId, page, size);
    print(result);
} catch (e) {
    print('Exception when calling ApprovalsApi->listExecutionApprovals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **executionId** | **String**| The execution whose approvals should be listed. | 
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectApproval**
> ApprovalRecord rejectApproval(approvalId, approvalDecisionRequest)

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 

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

final api_instance = ApprovalsApi();
final approvalId = approvalId_example; // String | The approval id.
final approvalDecisionRequest = ApprovalDecisionRequest(); // ApprovalDecisionRequest | 

try {
    final result = api_instance.rejectApproval(approvalId, approvalDecisionRequest);
    print(result);
} catch (e) {
    print('Exception when calling ApprovalsApi->rejectApproval: $e\n');
}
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

