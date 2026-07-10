# Braidrun.Sdk.Api.WebhookManagementApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**CreateWebhook**](WebhookManagementApi.md#createwebhook) | **POST** /api/webhooks | Create a webhook |
| [**DeleteWebhook**](WebhookManagementApi.md#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook |
| [**GetWebhook**](WebhookManagementApi.md#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id |
| [**GetWebhookStats**](WebhookManagementApi.md#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook |
| [**ListWebhooks**](WebhookManagementApi.md#listwebhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks |
| [**ListWorkflowWebhooks**](WebhookManagementApi.md#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks |
| [**UpdateWebhook**](WebhookManagementApi.md#updatewebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook |

<a id="createwebhook"></a>
# **CreateWebhook**
> WebhookRegistration CreateWebhook (CreateWebhookRequest createWebhookRequest)

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **createWebhookRequest** | [**CreateWebhookRequest**](CreateWebhookRequest.md) |  |  |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Webhook created. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **402** | The account&#39;s plan does not permit creating more webhooks. |  -  |
| **403** | This feature is not available for the account. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="deletewebhook"></a>
# **DeleteWebhook**
> void DeleteWebhook (string webhookId)

Delete a webhook


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **webhookId** | **string** | The webhook id. |  |

### Return type

void (empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Webhook deleted. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="getwebhook"></a>
# **GetWebhook**
> WebhookRegistration GetWebhook (string webhookId)

Get a webhook by id


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **webhookId** | **string** | The webhook id. |  |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhook found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="getwebhookstats"></a>
# **GetWebhookStats**
> WebhookStatsResponse GetWebhookStats (string webhookId, string range = null, string granularity = null)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **webhookId** | **string** | The webhook id. |  |
| **range** | **string** | Time window to report over. Defaults to &#x60;7d&#x60;. | [optional] [default to 7d] |
| **granularity** | **string** | Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [optional]  |

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Statistics returned. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="listwebhooks"></a>
# **ListWebhooks**
> ListWebhooks200Response ListWebhooks (int page = null, int size = null)

List the caller's webhooks

Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **page** | **int** | 1-based page number. Omit for the un-paginated response. | [optional]  |
| **size** | **int** | Page size. Omit for the un-paginated response. | [optional]  |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhooks listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="listworkflowwebhooks"></a>
# **ListWorkflowWebhooks**
> ListWebhooks200Response ListWorkflowWebhooks (string workflowId, int page = null, int size = null)

List a workflow's webhooks

Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **workflowId** | **string** | The workflow id. |  |
| **page** | **int** | 1-based page number. Omit for the un-paginated response. | [optional]  |
| **size** | **int** | Page size. Omit for the un-paginated response. | [optional]  |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhooks listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="updatewebhook"></a>
# **UpdateWebhook**
> WebhookRegistration UpdateWebhook (string webhookId, UpdateWebhookRequest updateWebhookRequest)

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **webhookId** | **string** | The webhook id. |  |
| **updateWebhookRequest** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md) |  |  |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhook updated. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

