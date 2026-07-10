# WebhookManagementAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWebhook**](WebhookManagementAPI.md#createwebhook) | **POST** /api/webhooks | Create a webhook
[**deleteWebhook**](WebhookManagementAPI.md#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
[**getWebhook**](WebhookManagementAPI.md#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
[**getWebhookStats**](WebhookManagementAPI.md#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
[**listWebhooks**](WebhookManagementAPI.md#listwebhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks
[**listWorkflowWebhooks**](WebhookManagementAPI.md#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks
[**updateWebhook**](WebhookManagementAPI.md#updatewebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook


# **createWebhook**
```swift
    open class func createWebhook(createWebhookRequest: CreateWebhookRequest, completion: @escaping (_ data: WebhookRegistration?, _ error: Error?) -> Void)
```

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let createWebhookRequest = CreateWebhookRequest(workflowId: "workflowId_example", name: "name_example", description: "description_example", secretKey: "secretKey_example", apiKeyId: "apiKeyId_example", enabled: false, allowedSourceIps: ["allowedSourceIps_example"], variableMapping: "TODO") // CreateWebhookRequest | 

// Create a webhook
WebhookManagementAPI.createWebhook(createWebhookRequest: createWebhookRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createWebhookRequest** | [**CreateWebhookRequest**](CreateWebhookRequest.md) |  | 

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWebhook**
```swift
    open class func deleteWebhook(webhookId: String, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delete a webhook

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let webhookId = "webhookId_example" // String | The webhook id.

// Delete a webhook
WebhookManagementAPI.deleteWebhook(webhookId: webhookId) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String** | The webhook id. | 

### Return type

Void (empty response body)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhook**
```swift
    open class func getWebhook(webhookId: String, completion: @escaping (_ data: WebhookRegistration?, _ error: Error?) -> Void)
```

Get a webhook by id

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let webhookId = "webhookId_example" // String | The webhook id.

// Get a webhook by id
WebhookManagementAPI.getWebhook(webhookId: webhookId) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String** | The webhook id. | 

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhookStats**
```swift
    open class func getWebhookStats(webhookId: String, range: ModelRange_getWebhookStats? = nil, granularity: Granularity_getWebhookStats? = nil, completion: @escaping (_ data: WebhookStatsResponse?, _ error: Error?) -> Void)
```

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let webhookId = "webhookId_example" // String | The webhook id.
let range = "range_example" // String | Time window to report over. Defaults to `7d`. (optional) (default to ._7d)
let granularity = "granularity_example" // String | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise.  (optional)

// Get delivery statistics for a webhook
WebhookManagementAPI.getWebhookStats(webhookId: webhookId, range: range, granularity: granularity) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String** | The webhook id. | 
 **range** | **String** | Time window to report over. Defaults to &#x60;7d&#x60;. | [optional] [default to ._7d]
 **granularity** | **String** | Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [optional] 

### Return type

[**WebhookStatsResponse**](WebhookStatsResponse.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWebhooks**
```swift
    open class func listWebhooks(page: Int? = nil, size: Int? = nil, completion: @escaping (_ data: ListWebhooks200Response?, _ error: Error?) -> Void)
```

List the caller's webhooks

Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let page = 987 // Int | 1-based page number. Omit for the un-paginated response. (optional)
let size = 987 // Int | Page size. Omit for the un-paginated response. (optional)

// List the caller's webhooks
WebhookManagementAPI.listWebhooks(page: page, size: size) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **Int** | 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Int** | Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWorkflowWebhooks**
```swift
    open class func listWorkflowWebhooks(workflowId: String, page: Int? = nil, size: Int? = nil, completion: @escaping (_ data: ListWebhooks200Response?, _ error: Error?) -> Void)
```

List a workflow's webhooks

Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let workflowId = "workflowId_example" // String | The workflow id.
let page = 987 // Int | 1-based page number. Omit for the un-paginated response. (optional)
let size = 987 // Int | Page size. Omit for the un-paginated response. (optional)

// List a workflow's webhooks
WebhookManagementAPI.listWorkflowWebhooks(workflowId: workflowId, page: page, size: size) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **workflowId** | **String** | The workflow id. | 
 **page** | **Int** | 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **Int** | Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ListWebhooks200Response**](ListWebhooks200Response.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWebhook**
```swift
    open class func updateWebhook(webhookId: String, updateWebhookRequest: UpdateWebhookRequest, completion: @escaping (_ data: WebhookRegistration?, _ error: Error?) -> Void)
```

Update a webhook

Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import BraidrunSdk

let webhookId = "webhookId_example" // String | The webhook id.
let updateWebhookRequest = UpdateWebhookRequest(name: "name_example", description: "description_example", secretKey: "secretKey_example", apiKeyId: "apiKeyId_example", clearApiKeyId: false, enabled: false, allowedSourceIps: ["allowedSourceIps_example"], variableMapping: "TODO") // UpdateWebhookRequest | 

// Update a webhook
WebhookManagementAPI.updateWebhook(webhookId: webhookId, updateWebhookRequest: updateWebhookRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **String** | The webhook id. | 
 **updateWebhookRequest** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md) |  | 

### Return type

[**WebhookRegistration**](WebhookRegistration.md)

### Authorization

[SessionAuth](../README.md#SessionAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

