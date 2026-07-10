# \WebhookTriggersAPI

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**RespondToApprovalViaLink**](WebhookTriggersAPI.md#RespondToApprovalViaLink) | **Get** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
[**RespondToApprovalViaWebhook**](WebhookTriggersAPI.md#RespondToApprovalViaWebhook) | **Post** /api/webhook-trigger/approval | Approve or reject an approval via webhook
[**TriggerWebhook**](WebhookTriggersAPI.md#TriggerWebhook) | **Post** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
[**TriggerWebhookLegacy**](WebhookTriggersAPI.md#TriggerWebhookLegacy) | **Post** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)



## RespondToApprovalViaLink

> string RespondToApprovalViaLink(ctx, approvalId, decision).Confirm(confirm).Comment(comment).Execute()

Approve or reject an approval via a one-click link (returns HTML)



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	approvalId := "approvalId_example" // string | The approval id.
	decision := "decision_example" // string | The decision to record.
	confirm := "confirm_example" // string | Set to `1` to actually record the decision. (optional)
	comment := "comment_example" // string | Optional comment to attach to the decision. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.WebhookTriggersAPI.RespondToApprovalViaLink(context.Background(), approvalId, decision).Confirm(confirm).Comment(comment).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `WebhookTriggersAPI.RespondToApprovalViaLink``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RespondToApprovalViaLink`: string
	fmt.Fprintf(os.Stdout, "Response from `WebhookTriggersAPI.RespondToApprovalViaLink`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**approvalId** | **string** | The approval id. | 
**decision** | **string** | The decision to record. | 

### Other Parameters

Other parameters are passed through a pointer to a apiRespondToApprovalViaLinkRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


 **confirm** | **string** | Set to &#x60;1&#x60; to actually record the decision. | 
 **comment** | **string** | Optional comment to attach to the decision. | 

### Return type

**string**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/html

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RespondToApprovalViaWebhook

> ApprovalWebhookResult RespondToApprovalViaWebhook(ctx).ApprovalWebhookRequest(approvalWebhookRequest).Execute()

Approve or reject an approval via webhook



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	approvalWebhookRequest := *openapiclient.NewApprovalWebhookRequest("ApprovalId_example", "Decision_example") // ApprovalWebhookRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.WebhookTriggersAPI.RespondToApprovalViaWebhook(context.Background()).ApprovalWebhookRequest(approvalWebhookRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `WebhookTriggersAPI.RespondToApprovalViaWebhook``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RespondToApprovalViaWebhook`: ApprovalWebhookResult
	fmt.Fprintf(os.Stdout, "Response from `WebhookTriggersAPI.RespondToApprovalViaWebhook`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRespondToApprovalViaWebhookRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approvalWebhookRequest** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md) |  | 

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## TriggerWebhook

> WebhookTriggerResponse TriggerWebhook(ctx, webhookId).RequestBody(requestBody).Execute()

Trigger a workflow via its webhook



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	webhookId := "webhookId_example" // string | The webhook id.
	requestBody := map[string]interface{}{"key": interface{}(123)} // map[string]interface{} |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.WebhookTriggersAPI.TriggerWebhook(context.Background(), webhookId).RequestBody(requestBody).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `WebhookTriggersAPI.TriggerWebhook``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `TriggerWebhook`: WebhookTriggerResponse
	fmt.Fprintf(os.Stdout, "Response from `WebhookTriggersAPI.TriggerWebhook`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**webhookId** | **string** | The webhook id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiTriggerWebhookRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **requestBody** | **map[string]interface{}** |  | 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## TriggerWebhookLegacy

> WebhookTriggerResponse TriggerWebhookLegacy(ctx, webhookId).RequestBody(requestBody).Execute()

Trigger a workflow via its webhook (legacy URL)



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/GIT_USER_ID/GIT_REPO_ID"
)

func main() {
	webhookId := "webhookId_example" // string | The webhook id.
	requestBody := map[string]interface{}{"key": interface{}(123)} // map[string]interface{} |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.WebhookTriggersAPI.TriggerWebhookLegacy(context.Background(), webhookId).RequestBody(requestBody).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `WebhookTriggersAPI.TriggerWebhookLegacy``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `TriggerWebhookLegacy`: WebhookTriggerResponse
	fmt.Fprintf(os.Stdout, "Response from `WebhookTriggersAPI.TriggerWebhookLegacy`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**webhookId** | **string** | The webhook id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiTriggerWebhookLegacyRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **requestBody** | **map[string]interface{}** |  | 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

