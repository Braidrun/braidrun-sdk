# BraidrunSdk.WebhookManagementApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWebhook**](WebhookManagementApi.md#createWebhook) | **POST** /api/webhooks | Create a webhook
[**deleteWebhook**](WebhookManagementApi.md#deleteWebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
[**getWebhook**](WebhookManagementApi.md#getWebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
[**getWebhookStats**](WebhookManagementApi.md#getWebhookStats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
[**listWebhooks**](WebhookManagementApi.md#listWebhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks
[**listWorkflowWebhooks**](WebhookManagementApi.md#listWorkflowWebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks
[**updateWebhook**](WebhookManagementApi.md#updateWebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook



## createWebhook

> WebhookRegistration createWebhook(createWebhookRequest)

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (&#x60;apiKeyId&#x60;) over the legacy HMAC &#x60;secretKey&#x60;.  May be rejected by plan/quota feature gates (&#x60;402&#x60;/&#x60;403&#x60;). 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure Bearer access token for authorization: SessionAuth
let SessionAuth = defaultClient.authentications['SessionAuth'];
SessionAuth.accessToken = "YOUR ACCESS TOKEN"

let apiInstance = new BraidrunSdk.WebhookManagementApi();
let createWebhookRequest = new BraidrunSdk.CreateWebhookRequest(); // CreateWebhookRequest | 
apiInstance.createWebhook(createWebhookRequest, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createWebhookRequest** | [**CreateWebhookRequest**](CreateWebhookRequest.md)|  | 

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## deleteWebhook

> deleteWebhook(webhookId)

Delete a webhook

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure Bearer access token for authorization: SessionAuth
let SessionAuth = defaultClient.authentications['SessionAuth'];
SessionAuth.accessToken = "YOUR ACCESS TOKEN"

let apiInstance = new BraidrunSdk.WebhookManagementApi();
let webhookId = "webhookId_example"; // String | The webhook id.
apiInstance.deleteWebhook(webhookId, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully.');
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 

### Return type

null (empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## getWebhook

> WebhookRegistration getWebhook(webhookId)

Get a webhook by id

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure Bearer access token for authorization: SessionAuth
let SessionAuth = defaultClient.authentications['SessionAuth'];
SessionAuth.accessToken = "YOUR ACCESS TOKEN"

let apiInstance = new BraidrunSdk.WebhookManagementApi();
let webhookId = "webhookId_example"; // String | The webhook id.
apiInstance.getWebhook(webhookId, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## getWebhookStats

> WebhookStatsResponse getWebhookStats(webhookId, opts)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure Bearer access token for authorization: SessionAuth
let SessionAuth = defaultClient.authentications['SessionAuth'];
SessionAuth.accessToken = "YOUR ACCESS TOKEN"

let apiInstance = new BraidrunSdk.WebhookManagementApi();
let webhookId = "webhookId_example"; // String | The webhook id.
let opts = {
  'range': "'7d'", // String | Time window to report over. Defaults to `7d`.
  'granularity': "granularity_example" // String | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise. 
};
apiInstance.getWebhookStats(webhookId, opts, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 
 **range** | **String**| Time window to report over. Defaults to &#x60;7d&#x60;. | [optional] [default to &#39;7d&#39;]
 **granularity** | **String**| Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [optional] 

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## listWebhooks

> ListWebhooks200Response listWebhooks(opts)

List the caller&#39;s webhooks

Lists every webhook registration owned by the caller.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure Bearer access token for authorization: SessionAuth
let SessionAuth = defaultClient.authentications['SessionAuth'];
SessionAuth.accessToken = "YOUR ACCESS TOKEN"

let apiInstance = new BraidrunSdk.WebhookManagementApi();
let opts = {
  'page': 56, // Number | 1-based page number. Omit for the un-paginated response.
  'size': 56 // Number | Page size. Omit for the un-paginated response.
};
apiInstance.listWebhooks(opts, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **Number**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Number**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## listWorkflowWebhooks

> ListWebhooks200Response listWorkflowWebhooks(workflowId, opts)

List a workflow&#39;s webhooks

Lists the webhooks registered against a single workflow.  * Without &#x60;page&#x60;/&#x60;size&#x60; the response is a bare array of webhooks. * With &#x60;page&#x60;/&#x60;size&#x60; the response is a page envelope. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure Bearer access token for authorization: SessionAuth
let SessionAuth = defaultClient.authentications['SessionAuth'];
SessionAuth.accessToken = "YOUR ACCESS TOKEN"

let apiInstance = new BraidrunSdk.WebhookManagementApi();
let workflowId = "workflowId_example"; // String | The workflow id.
let opts = {
  'page': 56, // Number | 1-based page number. Omit for the un-paginated response.
  'size': 56 // Number | Page size. Omit for the un-paginated response.
};
apiInstance.listWorkflowWebhooks(workflowId, opts, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **workflowId** | **String**| The workflow id. | 
 **page** | **Number**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Number**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## updateWebhook

> WebhookRegistration updateWebhook(webhookId, updateWebhookRequest)

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set &#x60;clearApiKeyId: true&#x60; to detach a bound API key and fall back to legacy HMAC auth. 

### Example

```javascript
import BraidrunSdk from 'braidrun-sdk';
let defaultClient = BraidrunSdk.ApiClient.instance;
// Configure Bearer access token for authorization: SessionAuth
let SessionAuth = defaultClient.authentications['SessionAuth'];
SessionAuth.accessToken = "YOUR ACCESS TOKEN"

let apiInstance = new BraidrunSdk.WebhookManagementApi();
let webhookId = "webhookId_example"; // String | The webhook id.
let updateWebhookRequest = new BraidrunSdk.UpdateWebhookRequest(); // UpdateWebhookRequest | 
apiInstance.updateWebhook(webhookId, updateWebhookRequest, (error, data, response) => {
  if (error) {
    console.error(error);
  } else {
    console.log('API called successfully. Returned data: ' + data);
  }
});
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 
 **updateWebhookRequest** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md)|  | 

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

