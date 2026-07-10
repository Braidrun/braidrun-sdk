# WebhookManagementApi

All URIs are relative to *https://braidrun.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createWebhook**](WebhookManagementApi.md#createwebhookoperation) | **POST** /api/webhooks | Create a webhook |
| [**deleteWebhook**](WebhookManagementApi.md#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook |
| [**getWebhook**](WebhookManagementApi.md#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id |
| [**getWebhookStats**](WebhookManagementApi.md#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook |
| [**listWebhooks**](WebhookManagementApi.md#listwebhooks) | **GET** /api/webhooks | List the caller\&#39;s webhooks |
| [**listWorkflowWebhooks**](WebhookManagementApi.md#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow\&#39;s webhooks |
| [**updateWebhook**](WebhookManagementApi.md#updatewebhookoperation) | **PUT** /api/webhooks/{webhookId} | Update a webhook |



## createWebhook

> WebhookRegistration createWebhook(createWebhookRequest)

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (&#x60;apiKeyId&#x60;) over the legacy HMAC &#x60;secretKey&#x60;.  May be rejected by plan/quota feature gates (&#x60;402&#x60;/&#x60;403&#x60;). 

### Example

```ts
import {
  Configuration,
  WebhookManagementApi,
} from 'braidrun-sdk';
import type { CreateWebhookOperationRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // Configure HTTP bearer authorization: SessionAuth
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new WebhookManagementApi(config);

  const body = {
    // CreateWebhookRequest
    createWebhookRequest: ...,
  } satisfies CreateWebhookOperationRequest;

  try {
    const data = await api.createWebhook(body);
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
| **createWebhookRequest** | [CreateWebhookRequest](CreateWebhookRequest.md) |  | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Webhook created. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **402** | The account\&#39;s plan does not permit creating more webhooks. |  -  |
| **403** | This feature is not available for the account. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## deleteWebhook

> deleteWebhook(webhookId)

Delete a webhook

### Example

```ts
import {
  Configuration,
  WebhookManagementApi,
} from 'braidrun-sdk';
import type { DeleteWebhookRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // Configure HTTP bearer authorization: SessionAuth
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new WebhookManagementApi(config);

  const body = {
    // string | The webhook id.
    webhookId: webhookId_example,
  } satisfies DeleteWebhookRequest;

  try {
    const data = await api.deleteWebhook(body);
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
| **webhookId** | `string` | The webhook id. | [Defaults to `undefined`] |

### Return type

`void` (Empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Webhook deleted. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getWebhook

> WebhookRegistration getWebhook(webhookId)

Get a webhook by id

### Example

```ts
import {
  Configuration,
  WebhookManagementApi,
} from 'braidrun-sdk';
import type { GetWebhookRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // Configure HTTP bearer authorization: SessionAuth
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new WebhookManagementApi(config);

  const body = {
    // string | The webhook id.
    webhookId: webhookId_example,
  } satisfies GetWebhookRequest;

  try {
    const data = await api.getWebhook(body);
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
| **webhookId** | `string` | The webhook id. | [Defaults to `undefined`] |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhook found. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getWebhookStats

> WebhookStatsResponse getWebhookStats(webhookId, range, granularity)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Example

```ts
import {
  Configuration,
  WebhookManagementApi,
} from 'braidrun-sdk';
import type { GetWebhookStatsRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // Configure HTTP bearer authorization: SessionAuth
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new WebhookManagementApi(config);

  const body = {
    // string | The webhook id.
    webhookId: webhookId_example,
    // '24h' | '7d' | '30d' | Time window to report over. Defaults to `7d`. (optional)
    range: range_example,
    // 'hour' | 'day' | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise.  (optional)
    granularity: granularity_example,
  } satisfies GetWebhookStatsRequest;

  try {
    const data = await api.getWebhookStats(body);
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
| **webhookId** | `string` | The webhook id. | [Defaults to `undefined`] |
| **range** | `24h`, `7d`, `30d` | Time window to report over. Defaults to &#x60;7d&#x60;. | [Optional] [Defaults to `&#39;7d&#39;`] [Enum: 24h, 7d, 30d] |
| **granularity** | `hour`, `day` | Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [Optional] [Defaults to `undefined`] [Enum: hour, day] |

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Statistics returned. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listWebhooks

> ListWebhooks200Response listWebhooks(page, size)

List the caller\&#39;s webhooks

Lists every webhook registration owned by the caller.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example

```ts
import {
  Configuration,
  WebhookManagementApi,
} from 'braidrun-sdk';
import type { ListWebhooksRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // Configure HTTP bearer authorization: SessionAuth
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new WebhookManagementApi(config);

  const body = {
    // number | 1-based page number. Omit for the un-paginated response. (optional)
    page: 56,
    // number | Page size. Omit for the un-paginated response. (optional)
    size: 56,
  } satisfies ListWebhooksRequest;

  try {
    const data = await api.listWebhooks(body);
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
| **page** | `number` | 1-based page number. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |
| **size** | `number` | Page size. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhooks listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listWorkflowWebhooks

> ListWebhooks200Response listWorkflowWebhooks(workflowId, page, size)

List a workflow\&#39;s webhooks

Lists the webhooks registered against a single workflow.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example

```ts
import {
  Configuration,
  WebhookManagementApi,
} from 'braidrun-sdk';
import type { ListWorkflowWebhooksRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // Configure HTTP bearer authorization: SessionAuth
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new WebhookManagementApi(config);

  const body = {
    // string | The workflow id.
    workflowId: workflowId_example,
    // number | 1-based page number. Omit for the un-paginated response. (optional)
    page: 56,
    // number | Page size. Omit for the un-paginated response. (optional)
    size: 56,
  } satisfies ListWorkflowWebhooksRequest;

  try {
    const data = await api.listWorkflowWebhooks(body);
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
| **workflowId** | `string` | The workflow id. | [Defaults to `undefined`] |
| **page** | `number` | 1-based page number. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |
| **size** | `number` | Page size. Omit for the un-paginated response. | [Optional] [Defaults to `undefined`] |

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhooks listed successfully. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## updateWebhook

> WebhookRegistration updateWebhook(webhookId, updateWebhookRequest)

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set &#x60;clearApiKeyId: true&#x60; to detach a bound API key and fall back to legacy HMAC auth. 

### Example

```ts
import {
  Configuration,
  WebhookManagementApi,
} from 'braidrun-sdk';
import type { UpdateWebhookOperationRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // Configure HTTP bearer authorization: SessionAuth
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new WebhookManagementApi(config);

  const body = {
    // string | The webhook id.
    webhookId: webhookId_example,
    // UpdateWebhookRequest
    updateWebhookRequest: ...,
  } satisfies UpdateWebhookOperationRequest;

  try {
    const data = await api.updateWebhook(body);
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
| **webhookId** | `string` | The webhook id. | [Defaults to `undefined`] |
| **updateWebhookRequest** | [UpdateWebhookRequest](UpdateWebhookRequest.md) |  | |

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Webhook updated. |  -  |
| **400** | The request was malformed or failed validation. |  -  |
| **401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
| **404** | The requested resource was not found. |  -  |
| **500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

