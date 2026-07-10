# ApprovalsApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**approveApproval**](ApprovalsApi.md#approveApproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval |
| [**getApproval**](ApprovalsApi.md#getApproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval |
| [**listApprovals**](ApprovalsApi.md#listApprovals) | **GET** /api/v1/approvals | List approvals |
| [**listExecutionApprovals**](ApprovalsApi.md#listExecutionApprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution |
| [**rejectApproval**](ApprovalsApi.md#rejectApproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval |


<a id="approveApproval"></a>
# **approveApproval**
> ApprovalRecord approveApproval(approvalId, approvalDecisionRequest)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ApprovalsApi()
val approvalId : kotlin.String = approvalId_example // kotlin.String | The approval id.
val approvalDecisionRequest : ApprovalDecisionRequest =  // ApprovalDecisionRequest | 
try {
    val result : ApprovalRecord = apiInstance.approveApproval(approvalId, approvalDecisionRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ApprovalsApi#approveApproval")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ApprovalsApi#approveApproval")
    e.printStackTrace()
}
```

### Parameters
| **approvalId** | **kotlin.String**| The approval id. | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="getApproval"></a>
# **getApproval**
> ApprovalRecord getApproval(approvalId)

Get a single approval

Returns one approval with its full &#x60;reviewableGroups[].items&#x60; payload.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ApprovalsApi()
val approvalId : kotlin.String = approvalId_example // kotlin.String | The approval id.
try {
    val result : ApprovalRecord = apiInstance.getApproval(approvalId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ApprovalsApi#getApproval")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ApprovalsApi#getApproval")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approvalId** | **kotlin.String**| The approval id. | |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listApprovals"></a>
# **listApprovals**
> ApprovalListResponse listApprovals(status, page, size)

List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full &#x60;reviewableGroups[].items&#x60;.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ApprovalsApi()
val status : ApprovalStatusEnum =  // ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`).
val page : kotlin.Int = 56 // kotlin.Int | 1-based page number. Omit for the un-paginated response.
val size : kotlin.Int = 56 // kotlin.Int | Page size. Omit for the un-paginated response.
try {
    val result : ApprovalListResponse = apiInstance.listApprovals(status, page, size)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ApprovalsApi#listApprovals")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ApprovalsApi#listApprovals")
    e.printStackTrace()
}
```

### Parameters
| **status** | [**ApprovalStatusEnum**](.md)| Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional] [enum: PENDING, APPROVED, REJECTED, EXPIRED] |
| **page** | **kotlin.Int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **size** | **kotlin.Int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listExecutionApprovals"></a>
# **listExecutionApprovals**
> ApprovalListResponse listExecutionApprovals(executionId, page, size)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ApprovalsApi()
val executionId : kotlin.String = executionId_example // kotlin.String | The execution whose approvals should be listed.
val page : kotlin.Int = 56 // kotlin.Int | 1-based page number. Omit for the un-paginated response.
val size : kotlin.Int = 56 // kotlin.Int | Page size. Omit for the un-paginated response.
try {
    val result : ApprovalListResponse = apiInstance.listExecutionApprovals(executionId, page, size)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ApprovalsApi#listExecutionApprovals")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ApprovalsApi#listExecutionApprovals")
    e.printStackTrace()
}
```

### Parameters
| **executionId** | **kotlin.String**| The execution whose approvals should be listed. | |
| **page** | **kotlin.Int**| 1-based page number. Omit for the un-paginated response. | [optional] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **size** | **kotlin.Int**| Page size. Omit for the un-paginated response. | [optional] |

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="rejectApproval"></a>
# **rejectApproval**
> ApprovalRecord rejectApproval(approvalId, approvalDecisionRequest)

Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** &#x60;APPROVAL_RESPOND&#x60;. 

### Example
```kotlin
// Import classes:
//import com.braidrun.sdk.infrastructure.*
//import com.braidrun.sdk.models.*

val apiInstance = ApprovalsApi()
val approvalId : kotlin.String = approvalId_example // kotlin.String | The approval id.
val approvalDecisionRequest : ApprovalDecisionRequest =  // ApprovalDecisionRequest | 
try {
    val result : ApprovalRecord = apiInstance.rejectApproval(approvalId, approvalDecisionRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ApprovalsApi#rejectApproval")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ApprovalsApi#rejectApproval")
    e.printStackTrace()
}
```

### Parameters
| **approvalId** | **kotlin.String**| The approval id. | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **approvalDecisionRequest** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] |

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization


Configure ApiKeyHeader:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""
Configure ApiKeyAuth statically:
```kotlin
ApiClient.accessToken = ""
```
Configure ApiKeyAuth dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```
Configure ApiKeyQuery:
    ApiClient.apiKey["api_key"] = ""
    ApiClient.apiKeyPrefix["api_key"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

