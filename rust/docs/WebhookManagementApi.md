# \WebhookManagementApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create_webhook**](WebhookManagementApi.md#create_webhook) | **POST** /api/webhooks | Create a webhook
[**delete_webhook**](WebhookManagementApi.md#delete_webhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
[**get_webhook**](WebhookManagementApi.md#get_webhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
[**get_webhook_stats**](WebhookManagementApi.md#get_webhook_stats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
[**list_webhooks**](WebhookManagementApi.md#list_webhooks) | **GET** /api/webhooks | List the caller's webhooks
[**list_workflow_webhooks**](WebhookManagementApi.md#list_workflow_webhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow's webhooks
[**update_webhook**](WebhookManagementApi.md#update_webhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook



## create_webhook

> models::WebhookRegistration create_webhook(create_webhook_request)
Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**create_webhook_request** | [**CreateWebhookRequest**](CreateWebhookRequest.md) |  | [required] |

### Return type

[**models::WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## delete_webhook

> delete_webhook(webhook_id)
Delete a webhook

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**webhook_id** | **String** | The webhook id. | [required] |

### Return type

 (empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_webhook

> models::WebhookRegistration get_webhook(webhook_id)
Get a webhook by id

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**webhook_id** | **String** | The webhook id. | [required] |

### Return type

[**models::WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_webhook_stats

> models::WebhookStatsResponse get_webhook_stats(webhook_id, range, granularity)
Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**webhook_id** | **String** | The webhook id. | [required] |
**range** | Option<**String**> | Time window to report over. Defaults to `7d`. |  |[default to 7d]
**granularity** | Option<**String**> | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise.  |  |

### Return type

[**models::WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_webhooks

> models::ListWebhooks200Response list_webhooks(page, size)
List the caller's webhooks

Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**page** | Option<**i32**> | 1-based page number. Omit for the un-paginated response. |  |
**size** | Option<**i32**> | Page size. Omit for the un-paginated response. |  |

### Return type

[**models::ListWebhooks200Response**](listWebhooks_200_response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_workflow_webhooks

> models::ListWebhooks200Response list_workflow_webhooks(workflow_id, page, size)
List a workflow's webhooks

Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**workflow_id** | **String** | The workflow id. | [required] |
**page** | Option<**i32**> | 1-based page number. Omit for the un-paginated response. |  |
**size** | Option<**i32**> | Page size. Omit for the un-paginated response. |  |

### Return type

[**models::ListWebhooks200Response**](listWebhooks_200_response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## update_webhook

> models::WebhookRegistration update_webhook(webhook_id, update_webhook_request)
Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**webhook_id** | **String** | The webhook id. | [required] |
**update_webhook_request** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md) |  | [required] |

### Return type

[**models::WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

