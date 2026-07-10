# ApprovalsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**approveApproval**](ApprovalsApi.md#approveapproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval |
| [**getApproval**](ApprovalsApi.md#getapproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval |
| [**listApprovals**](ApprovalsApi.md#listapprovals) | **GET** /api/v1/approvals | List approvals |
| [**listExecutionApprovals**](ApprovalsApi.md#listexecutionapprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution |
| [**rejectApproval**](ApprovalsApi.md#rejectapproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval |



## approveApproval

> ApprovalRecord approveApproval(approvalId, approvalDecisionRequest)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example

```ts
import {
  Configuration,
  ApprovalsApi,
} from 'braidrun-sdk';
import type { ApproveApprovalRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ApprovalsApi(config);

  const body = {
    // string | The approval id.
    approvalId: approvalId_example,
    // ApprovalDecisionRequest (optional)
    approvalDecisionRequest: ...,
  } satisfies ApproveApprovalRequest;

  try {
    const data = await api.approveApproval(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **approvalId** | `string` | The approval id. | [Defaults to `undefined`] |
| **approvalDecisionRequest** | [ApprovalDecisionRequest](ApprovalDecisionRequest.md) |  | [Optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approval recorded. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getApproval

> ApprovalRecord getApproval(approvalId)

Get a single approval

Returns one approval with its full &#x60;reviewableGroups[].items&#x60; payload.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example

```ts
import {
  Configuration,
  ApprovalsApi,
} from 'braidrun-sdk';
import type { GetApprovalRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ApprovalsApi(config);

  const body = {
    // string | The approval id.
    approvalId: approvalId_example,
  } satisfies GetApprovalRequest;

  try {
    const data = await api.getApproval(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **approvalId** | `string` | The approval id. | [Defaults to `undefined`] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approval found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listApprovals

> ApprovalListResponse listApprovals(status, page, size)

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full &#x60;reviewableGroups[].items&#x60;.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example

```ts
import {
  Configuration,
  ApprovalsApi,
} from 'braidrun-sdk';
import type { ListApprovalsRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ApprovalsApi(config);

  const body = {
    // ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`). (optional)
    status: ...,
    // number | 1-based page number. Omit for the un-paginated response. (optional)
    page: 56,
    // number | Page size. Omit for the un-paginated response. (optional)
    size: 56,
  } satisfies ListApprovalsRequest;

  try {
    const data = await api.listApprovals(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **status** | `ApprovalStatusEnum` | Filter by approval status (e.g. &#x60;PENDING&#x60;). | [Optional] [Defaults to `undefined`] [Enum: PENDING, APPROVED, REJECTED, EXPIRED] |
| **page** | `number` | 1-based page number. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |
| **size** | `number` | Page size. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approvals listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listExecutionApprovals

> ApprovalListResponse listExecutionApprovals(executionId, page, size)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example

```ts
import {
  Configuration,
  ApprovalsApi,
} from 'braidrun-sdk';
import type { ListExecutionApprovalsRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ApprovalsApi(config);

  const body = {
    // string | The execution whose approvals should be listed.
    executionId: executionId_example,
    // number | 1-based page number. Omit for the un-paginated response. (optional)
    page: 56,
    // number | Page size. Omit for the un-paginated response. (optional)
    size: 56,
  } satisfies ListExecutionApprovalsRequest;

  try {
    const data = await api.listExecutionApprovals(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **executionId** | `string` | The execution whose approvals should be listed. | [Defaults to `undefined`] |
| **page** | `number` | 1-based page number. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |
| **size** | `number` | Page size. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Approvals listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## rejectApproval

> ApprovalRecord rejectApproval(approvalId, approvalDecisionRequest)

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example

```ts
import {
  Configuration,
  ApprovalsApi,
} from 'braidrun-sdk';
import type { RejectApprovalRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ApprovalsApi(config);

  const body = {
    // string | The approval id.
    approvalId: approvalId_example,
    // ApprovalDecisionRequest (optional)
    approvalDecisionRequest: ...,
  } satisfies RejectApprovalRequest;

  try {
    const data = await api.rejectApproval(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **approvalId** | `string` | The approval id. | [Defaults to `undefined`] |
| **approvalDecisionRequest** | [ApprovalDecisionRequest](ApprovalDecisionRequest.md) |  | [Optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Rejection recorded. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

