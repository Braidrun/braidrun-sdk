# braidrun_sdk.api.WebhookManagementApi

## Load the API package
```dart
import 'package:braidrun_sdk/api.dart';
```

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWebhook**](WebhookManagementApi.md#createwebhook) | **POST** /api/webhooks | Create a webhook
[**deleteWebhook**](WebhookManagementApi.md#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
[**getWebhook**](WebhookManagementApi.md#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
[**getWebhookStats**](WebhookManagementApi.md#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
[**listWebhooks**](WebhookManagementApi.md#listwebhooks) | **GET** /api/webhooks | List the caller's webhooks
[**listWorkflowWebhooks**](WebhookManagementApi.md#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow's webhooks
[**updateWebhook**](WebhookManagementApi.md#updatewebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook


# **createWebhook**
> WebhookRegistration createWebhook(createWebhookRequest)

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: SessionAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhookManagementApi();
final createWebhookRequest = CreateWebhookRequest(); // CreateWebhookRequest | 

try {
    final result = api_instance.createWebhook(createWebhookRequest);
    print(result);
} catch (e) {
    print('Exception when calling WebhookManagementApi->createWebhook: $e\n');
}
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWebhook**
> deleteWebhook(webhookId)

Delete a webhook

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: SessionAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhookManagementApi();
final webhookId = webhookId_example; // String | The webhook id.

try {
    api_instance.deleteWebhook(webhookId);
} catch (e) {
    print('Exception when calling WebhookManagementApi->deleteWebhook: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 

### Return type

void (empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhook**
> WebhookRegistration getWebhook(webhookId)

Get a webhook by id

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: SessionAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhookManagementApi();
final webhookId = webhookId_example; // String | The webhook id.

try {
    final result = api_instance.getWebhook(webhookId);
    print(result);
} catch (e) {
    print('Exception when calling WebhookManagementApi->getWebhook: $e\n');
}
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhookStats**
> WebhookStatsResponse getWebhookStats(webhookId, range, granularity)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: SessionAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhookManagementApi();
final webhookId = webhookId_example; // String | The webhook id.
final range = range_example; // String | Time window to report over. Defaults to `7d`.
final granularity = granularity_example; // String | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise. 

try {
    final result = api_instance.getWebhookStats(webhookId, range, granularity);
    print(result);
} catch (e) {
    print('Exception when calling WebhookManagementApi->getWebhookStats: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String**| The webhook id. | 
 **range** | **String**| Time window to report over. Defaults to `7d`. | [optional] [default to '7d']
 **granularity** | **String**| Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise.  | [optional] 

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWebhooks**
> ListWebhooks200Response listWebhooks(page, size)

List the caller's webhooks

Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: SessionAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhookManagementApi();
final page = 56; // int | 1-based page number. Omit for the un-paginated response.
final size = 56; // int | Page size. Omit for the un-paginated response.

try {
    final result = api_instance.listWebhooks(page, size);
    print(result);
} catch (e) {
    print('Exception when calling WebhookManagementApi->listWebhooks: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWorkflowWebhooks**
> ListWebhooks200Response listWorkflowWebhooks(workflowId, page, size)

List a workflow's webhooks

Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: SessionAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhookManagementApi();
final workflowId = workflowId_example; // String | The workflow id.
final page = 56; // int | 1-based page number. Omit for the un-paginated response.
final size = 56; // int | Page size. Omit for the un-paginated response.

try {
    final result = api_instance.listWorkflowWebhooks(workflowId, page, size);
    print(result);
} catch (e) {
    print('Exception when calling WebhookManagementApi->listWorkflowWebhooks: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **workflowId** | **String**| The workflow id. | 
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWebhook**
> WebhookRegistration updateWebhook(webhookId, updateWebhookRequest)

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 

### Example
```dart
import 'package:braidrun_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: SessionAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('SessionAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhookManagementApi();
final webhookId = webhookId_example; // String | The webhook id.
final updateWebhookRequest = UpdateWebhookRequest(); // UpdateWebhookRequest | 

try {
    final result = api_instance.updateWebhook(webhookId, updateWebhookRequest);
    print(result);
} catch (e) {
    print('Exception when calling WebhookManagementApi->updateWebhook: $e\n');
}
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

