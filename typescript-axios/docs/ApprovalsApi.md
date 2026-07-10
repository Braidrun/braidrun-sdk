# ApprovalsApi

All URIs are relative to *https://braidrun.com*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**approveApproval**](#approveapproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval|
|[**getApproval**](#getapproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval|
|[**listApprovals**](#listapprovals) | **GET** /api/v1/approvals | List approvals|
|[**listExecutionApprovals**](#listexecutionapprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution|
|[**rejectApproval**](#rejectapproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval|

# **approveApproval**
> ApprovalRecord approveApproval()

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 

### Example

```typescript
import {
    ApprovalsApi,
    Configuration,
    ApprovalDecisionRequest
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ApprovalsApi(configuration);

let approvalId: string; //The approval id. (default to undefined)
let approvalDecisionRequest: ApprovalDecisionRequest; // (optional)

const { status, data } = await apiInstance.approveApproval(
    approvalId,
    approvalDecisionRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **approvalDecisionRequest** | **ApprovalDecisionRequest**|  | |
| **approvalId** | [**string**] | The approval id. | defaults to undefined|


### Return type

**ApprovalRecord**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Approval recorded. |  -  |
|**400** | The request was malformed or failed validation. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getApproval**
> ApprovalRecord getApproval()

Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 

### Example

```typescript
import {
    ApprovalsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ApprovalsApi(configuration);

let approvalId: string; //The approval id. (default to undefined)

const { status, data } = await apiInstance.getApproval(
    approvalId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **approvalId** | [**string**] | The approval id. | defaults to undefined|


### Return type

**ApprovalRecord**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Approval found. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listApprovals**
> ApprovalListResponse listApprovals()

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 

### Example

```typescript
import {
    ApprovalsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ApprovalsApi(configuration);

let status: ApprovalStatusEnum; //Filter by approval status (e.g. `PENDING`). (optional) (default to undefined)
let page: number; //1-based page number. Omit for the un-paginated response. (optional) (default to undefined)
let size: number; //Page size. Omit for the un-paginated response. (optional) (default to undefined)

const { status, data } = await apiInstance.listApprovals(
    status,
    page,
    size
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **status** | **ApprovalStatusEnum** | Filter by approval status (e.g. &#x60;PENDING&#x60;). | (optional) defaults to undefined|
| **page** | [**number**] | 1-based page number. Omit for the un-paginated response. | (optional) defaults to undefined|
| **size** | [**number**] | Page size. Omit for the un-paginated response. | (optional) defaults to undefined|


### Return type

**ApprovalListResponse**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Approvals listed successfully. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listExecutionApprovals**
> ApprovalListResponse listExecutionApprovals()

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 

### Example

```typescript
import {
    ApprovalsApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ApprovalsApi(configuration);

let executionId: string; //The execution whose approvals should be listed. (default to undefined)
let page: number; //1-based page number. Omit for the un-paginated response. (optional) (default to undefined)
let size: number; //Page size. Omit for the un-paginated response. (optional) (default to undefined)

const { status, data } = await apiInstance.listExecutionApprovals(
    executionId,
    page,
    size
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **executionId** | [**string**] | The execution whose approvals should be listed. | defaults to undefined|
| **page** | [**number**] | 1-based page number. Omit for the un-paginated response. | (optional) defaults to undefined|
| **size** | [**number**] | Page size. Omit for the un-paginated response. | (optional) defaults to undefined|


### Return type

**ApprovalListResponse**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Approvals listed successfully. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectApproval**
> ApprovalRecord rejectApproval()

Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 

### Example

```typescript
import {
    ApprovalsApi,
    Configuration,
    ApprovalDecisionRequest
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new ApprovalsApi(configuration);

let approvalId: string; //The approval id. (default to undefined)
let approvalDecisionRequest: ApprovalDecisionRequest; // (optional)

const { status, data } = await apiInstance.rejectApproval(
    approvalId,
    approvalDecisionRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **approvalDecisionRequest** | **ApprovalDecisionRequest**|  | |
| **approvalId** | [**string**] | The approval id. | defaults to undefined|


### Return type

**ApprovalRecord**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Rejection recorded. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

