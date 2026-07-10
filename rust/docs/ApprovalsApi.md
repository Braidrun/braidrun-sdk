# \ApprovalsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**approve_approval**](ApprovalsApi.md#approve_approval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval
[**get_approval**](ApprovalsApi.md#get_approval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval
[**list_approvals**](ApprovalsApi.md#list_approvals) | **GET** /api/v1/approvals | List approvals
[**list_execution_approvals**](ApprovalsApi.md#list_execution_approvals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution
[**reject_approval**](ApprovalsApi.md#reject_approval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval



## approve_approval

> models::ApprovalRecord approve_approval(approval_id, approval_decision_request)
Approve an approval

Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**approval_id** | **String** | The approval id. | [required] |
**approval_decision_request** | Option<[**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)> |  |  |

### Return type

[**models::ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_approval

> models::ApprovalRecord get_approval(approval_id)
Get a single approval

Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**approval_id** | **String** | The approval id. | [required] |

### Return type

[**models::ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_approvals

> models::ApprovalListResponse list_approvals(status, page, size)
List approvals

Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**status** | Option<[**ApprovalStatusEnum**](ApprovalStatusEnum.md)> | Filter by approval status (e.g. `PENDING`). |  |
**page** | Option<**i32**> | 1-based page number. Omit for the un-paginated response. |  |
**size** | Option<**i32**> | Page size. Omit for the un-paginated response. |  |

### Return type

[**models::ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_execution_approvals

> models::ApprovalListResponse list_execution_approvals(execution_id, page, size)
List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**execution_id** | **String** | The execution whose approvals should be listed. | [required] |
**page** | Option<**i32**> | 1-based page number. Omit for the un-paginated response. |  |
**size** | Option<**i32**> | Page size. Omit for the un-paginated response. |  |

### Return type

[**models::ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## reject_approval

> models::ApprovalRecord reject_approval(approval_id, approval_decision_request)
Reject an approval

Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**approval_id** | **String** | The approval id. | [required] |
**approval_decision_request** | Option<[**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)> |  |  |

### Return type

[**models::ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

