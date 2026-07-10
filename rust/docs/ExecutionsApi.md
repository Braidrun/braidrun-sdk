# \ExecutionsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancel_execution**](ExecutionsApi.md#cancel_execution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution
[**get_execution**](ExecutionsApi.md#get_execution) | **GET** /api/v1/executions/{id} | Get execution status
[**get_execution_result**](ExecutionsApi.md#get_execution_result) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution
[**list_executions**](ExecutionsApi.md#list_executions) | **GET** /api/v1/executions | List executions



## cancel_execution

> models::CancelExecutionResponse cancel_execution(id)
Cancel a running execution

Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The execution id. | [required] |

### Return type

[**models::CancelExecutionResponse**](CancelExecutionResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_execution

> models::ExecutionStatus get_execution(id)
Get execution status

Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The execution id. | [required] |

### Return type

[**models::ExecutionStatus**](ExecutionStatus.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_execution_result

> models::ExecutionResult get_execution_result(id)
Get the final result of an execution

Returns the execution's step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The execution id. | [required] |

### Return type

[**models::ExecutionResult**](ExecutionResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_executions

> models::PaginatedExecutions list_executions(page, size, workflow_id, status)
List executions

Returns a page of executions owned by / accessible to the API key's owner, most recent first.  **Required scope:** `EXECUTION_READ`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**page** | Option<**i32**> | 1-based page number. Omit for the un-paginated response. |  |
**size** | Option<**i32**> | Page size. Omit for the un-paginated response. |  |
**workflow_id** | Option<**String**> | Restrict the list to executions of this workflow. |  |
**status** | Option<[**ExecutionStatusEnum**](ExecutionStatusEnum.md)> | Restrict the list to executions with this status. |  |

### Return type

[**models::PaginatedExecutions**](PaginatedExecutions.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

