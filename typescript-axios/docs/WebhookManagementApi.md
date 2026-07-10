# WebhookManagementApi

All URIs are relative to *https://braidrun.com*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**createWebhook**](#createwebhook) | **POST** /api/webhooks | Create a webhook|
|[**deleteWebhook**](#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook|
|[**getWebhook**](#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id|
|[**getWebhookStats**](#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook|
|[**listWebhooks**](#listwebhooks) | **GET** /api/webhooks | List the caller\&#39;s webhooks|
|[**listWorkflowWebhooks**](#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow\&#39;s webhooks|
|[**updateWebhook**](#updatewebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook|

# **createWebhook**
> WebhookRegistration createWebhook(createWebhookRequest)

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 

### Example

```typescript
import {
    WebhookManagementApi,
    Configuration,
    CreateWebhookRequest
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WebhookManagementApi(configuration);

let createWebhookRequest: CreateWebhookRequest; //

const { status, data } = await apiInstance.createWebhook(
    createWebhookRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **createWebhookRequest** | **CreateWebhookRequest**|  | |


### Return type

**WebhookRegistration**

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**201** | Webhook created. |  -  |
|**400** | The request was malformed or failed validation. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**402** | The account\&#39;s plan does not permit creating more webhooks. |  -  |
|**403** | This feature is not available for the account. |  -  |
|**404** | The requested resource was not found. |  -  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWebhook**
> deleteWebhook()


### Example

```typescript
import {
    WebhookManagementApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WebhookManagementApi(configuration);

let webhookId: string; //The webhook id. (default to undefined)

const { status, data } = await apiInstance.deleteWebhook(
    webhookId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **webhookId** | [**string**] | The webhook id. | defaults to undefined|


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
|**204** | Webhook deleted. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhook**
> WebhookRegistration getWebhook()


### Example

```typescript
import {
    WebhookManagementApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WebhookManagementApi(configuration);

let webhookId: string; //The webhook id. (default to undefined)

const { status, data } = await apiInstance.getWebhook(
    webhookId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **webhookId** | [**string**] | The webhook id. | defaults to undefined|


### Return type

**WebhookRegistration**

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Webhook found. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhookStats**
> WebhookStatsResponse getWebhookStats()

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Example

```typescript
import {
    WebhookManagementApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WebhookManagementApi(configuration);

let webhookId: string; //The webhook id. (default to undefined)
let range: '24h' | '7d' | '30d'; //Time window to report over. Defaults to `7d`. (optional) (default to '7d')
let granularity: 'hour' | 'day'; //Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise.  (optional) (default to undefined)

const { status, data } = await apiInstance.getWebhookStats(
    webhookId,
    range,
    granularity
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **webhookId** | [**string**] | The webhook id. | defaults to undefined|
| **range** | [**&#39;24h&#39; | &#39;7d&#39; | &#39;30d&#39;**]**Array<&#39;24h&#39; &#124; &#39;7d&#39; &#124; &#39;30d&#39;>** | Time window to report over. Defaults to &#x60;7d&#x60;. | (optional) defaults to '7d'|
| **granularity** | [**&#39;hour&#39; | &#39;day&#39;**]**Array<&#39;hour&#39; &#124; &#39;day&#39;>** | Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | (optional) defaults to undefined|


### Return type

**WebhookStatsResponse**

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Statistics returned. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWebhooks**
> ListWebhooks200Response listWebhooks()

Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Example

```typescript
import {
    WebhookManagementApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WebhookManagementApi(configuration);

let page: number; //1-based page number. Omit for the un-paginated response. (optional) (default to undefined)
let size: number; //Page size. Omit for the un-paginated response. (optional) (default to undefined)

const { status, data } = await apiInstance.listWebhooks(
    page,
    size
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **page** | [**number**] | 1-based page number. Omit for the un-paginated response. | (optional) defaults to undefined|
| **size** | [**number**] | Page size. Omit for the un-paginated response. | (optional) defaults to undefined|


### Return type

**ListWebhooks200Response**

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Webhooks listed successfully. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWorkflowWebhooks**
> ListWebhooks200Response listWorkflowWebhooks()

Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Example

```typescript
import {
    WebhookManagementApi,
    Configuration
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WebhookManagementApi(configuration);

let workflowId: string; //The workflow id. (default to undefined)
let page: number; //1-based page number. Omit for the un-paginated response. (optional) (default to undefined)
let size: number; //Page size. Omit for the un-paginated response. (optional) (default to undefined)

const { status, data } = await apiInstance.listWorkflowWebhooks(
    workflowId,
    page,
    size
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **workflowId** | [**string**] | The workflow id. | defaults to undefined|
| **page** | [**number**] | 1-based page number. Omit for the un-paginated response. | (optional) defaults to undefined|
| **size** | [**number**] | Page size. Omit for the un-paginated response. | (optional) defaults to undefined|


### Return type

**ListWebhooks200Response**

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Webhooks listed successfully. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWebhook**
> WebhookRegistration updateWebhook(updateWebhookRequest)

Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 

### Example

```typescript
import {
    WebhookManagementApi,
    Configuration,
    UpdateWebhookRequest
} from 'braidrun-sdk-axios';

const configuration = new Configuration();
const apiInstance = new WebhookManagementApi(configuration);

let webhookId: string; //The webhook id. (default to undefined)
let updateWebhookRequest: UpdateWebhookRequest; //

const { status, data } = await apiInstance.updateWebhook(
    webhookId,
    updateWebhookRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **updateWebhookRequest** | **UpdateWebhookRequest**|  | |
| **webhookId** | [**string**] | The webhook id. | defaults to undefined|


### Return type

**WebhookRegistration**

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Webhook updated. |  -  |
|**400** | The request was malformed or failed validation. |  -  |
|**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
|**404** | The requested resource was not found. |  -  |
|**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

