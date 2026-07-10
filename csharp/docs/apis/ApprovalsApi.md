# Braidrun.Sdk.Api.ApprovalsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**ApproveApproval**](ApprovalsApi.md#approveapproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval |
| [**GetApproval**](ApprovalsApi.md#getapproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval |
| [**ListApprovals**](ApprovalsApi.md#listapprovals) | **GET** /api/v1/approvals | List approvals |
| [**ListExecutionApprovals**](ApprovalsApi.md#listexecutionapprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution |
| [**RejectApproval**](ApprovalsApi.md#rejectapproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval |

<a id="approveapproval"></a>
# **ApproveApproval**
> ApprovalRecord ApproveApproval (string approvalId, ApprovalDecisionRequest approvalDecisionRequest = null)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **approvalId** | **string** | The approval id. |  |
| **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | [optional]  |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approval recorded. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="getapproval"></a>
# **GetApproval**
> ApprovalRecord GetApproval (string approvalId)

Get a single approval

Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **approvalId** | **string** | The approval id. |  |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approval found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="listapprovals"></a>
# **ListApprovals**
> ApprovalListResponse ListApprovals (ApprovalStatusEnum status = null, int page = null, int size = null)

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **status** | **ApprovalStatusEnum** | Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional]  |
| **page** | **int** | 1-based page number. Omit for the un-paginated response. | [optional]  |
| **size** | **int** | Page size. Omit for the un-paginated response. | [optional]  |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approvals listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="listexecutionapprovals"></a>
# **ListExecutionApprovals**
> ApprovalListResponse ListExecutionApprovals (string executionId, int page = null, int size = null)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **executionId** | **string** | The execution whose approvals should be listed. |  |
| **page** | **int** | 1-based page number. Omit for the un-paginated response. | [optional]  |
| **size** | **int** | Page size. Omit for the un-paginated response. | [optional]  |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approvals listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="rejectapproval"></a>
# **RejectApproval**
> ApprovalRecord RejectApproval (string approvalId, ApprovalDecisionRequest approvalDecisionRequest = null)

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **approvalId** | **string** | The approval id. |  |
| **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md) |  | [optional]  |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Rejection recorded. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

