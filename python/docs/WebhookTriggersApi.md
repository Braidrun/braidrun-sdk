# braidrun_sdk.WebhookTriggersApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**respond_to_approval_via_link**](WebhookTriggersApi.md#respond_to_approval_via_link) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
[**respond_to_approval_via_webhook**](WebhookTriggersApi.md#respond_to_approval_via_webhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook
[**trigger_webhook**](WebhookTriggersApi.md#trigger_webhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
[**trigger_webhook_legacy**](WebhookTriggersApi.md#trigger_webhook_legacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)


# **respond_to_approval_via_link**
> str respond_to_approval_via_link(approval_id, decision, confirm=confirm, comment=comment)

Approve or reject an approval via a one-click link (returns HTML)

A GET-friendly, two-step variant of the approval webhook intended for
one-click links in email / Slack / Telegram messages. **This endpoint
returns an HTML page, not JSON**, and is therefore of limited use to a
generated SDK — it is documented for completeness.

* A first GET without `?confirm=1` renders a confirmation page and
  performs no action (so link-preview bots cannot decide on the user's
  behalf).
* A GET with `?confirm=1` records the decision.

The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header,
`X-API-Key`, or the `api_key` query parameter.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookTriggersApi(api_client)
    approval_id = 'approval_id_example' # str | The approval id.
    decision = 'decision_example' # str | The decision to record.
    confirm = 'confirm_example' # str | Set to `1` to actually record the decision. (optional)
    comment = 'comment_example' # str | Optional comment to attach to the decision. (optional)

    try:
        # Approve or reject an approval via a one-click link (returns HTML)
        api_response = api_instance.respond_to_approval_via_link(approval_id, decision, confirm=confirm, comment=comment)
        print("The response of WebhookTriggersApi->respond_to_approval_via_link:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookTriggersApi->respond_to_approval_via_link: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approval_id** | **str**| The approval id. | 
 **decision** | **str**| The decision to record. | 
 **confirm** | **str**| Set to &#x60;1&#x60; to actually record the decision. | [optional] 
 **comment** | **str**| Optional comment to attach to the decision. | [optional] 

### Return type

**str**

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/html

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Confirmation page or result page. |  -  |
**401** | API key invalid or missing the &#x60;APPROVAL_RESPOND&#x60; scope. |  -  |
**429** | Rate limit exceeded. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **respond_to_approval_via_webhook**
> ApprovalWebhookResult respond_to_approval_via_webhook(approval_webhook_request)

Approve or reject an approval via webhook

Records an approval decision on behalf of the API key's owner. The key
must carry the `APPROVAL_RESPOND` scope, and its owner must be an
authorized approver for the referenced approval.

The request body is capped at 64 KB.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.approval_webhook_request import ApprovalWebhookRequest
from braidrun_sdk.models.approval_webhook_result import ApprovalWebhookResult
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookTriggersApi(api_client)
    approval_webhook_request = braidrun_sdk.ApprovalWebhookRequest() # ApprovalWebhookRequest | 

    try:
        # Approve or reject an approval via webhook
        api_response = api_instance.respond_to_approval_via_webhook(approval_webhook_request)
        print("The response of WebhookTriggersApi->respond_to_approval_via_webhook:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookTriggersApi->respond_to_approval_via_webhook: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approval_webhook_request** | [**ApprovalWebhookRequest**](ApprovalWebhookRequest.md)|  | 

### Return type

[**ApprovalWebhookResult**](ApprovalWebhookResult.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Decision recorded. |  -  |
**400** | Invalid body or decision value. |  -  |
**401** | Invalid or unauthorized API key. |  -  |
**403** | The key owner is not an authorized approver. |  -  |
**404** | Approval not found or not accessible. |  -  |
**409** | The approval has already been decided. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **trigger_webhook**
> WebhookTriggerResponse trigger_webhook(webhook_id, request_body=request_body)

Trigger a workflow via its webhook

Starts an execution of the workflow bound to this webhook. This is the
canonical public trigger URL.

**Authentication is per-webhook** and depends on how the webhook was
configured:

* If the webhook is bound to an API key (`apiKeyId`), send that key as
  a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope.
* If the webhook uses a legacy HMAC secret (`secretKey`), send the
  hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`
  header.
* If the webhook has neither configured, the trigger is unauthenticated.

The request body is an arbitrary JSON object; the webhook's
`variableMapping` decides how its fields become workflow inputs. The
payload is capped at 1 MB.


### Example

* Api Key Authentication (ApiKeyHeader):
* Api Key Authentication (WebhookSignature):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.webhook_trigger_response import WebhookTriggerResponse
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure API key authorization: WebhookSignature
configuration.api_key['WebhookSignature'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['WebhookSignature'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookTriggersApi(api_client)
    webhook_id = 'webhook_id_example' # str | The webhook id.
    request_body = None # Dict[str, object] |  (optional)

    try:
        # Trigger a workflow via its webhook
        api_response = api_instance.trigger_webhook(webhook_id, request_body=request_body)
        print("The response of WebhookTriggersApi->trigger_webhook:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookTriggersApi->trigger_webhook: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhook_id** | **str**| The webhook id. | 
 **request_body** | [**Dict[str, object]**](object.md)|  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Workflow execution started. |  -  |
**400** | Invalid JSON payload. |  -  |
**401** | Invalid credentials for this webhook. |  -  |
**403** | The request&#39;s source IP is not in the webhook&#39;s allow-list. |  -  |
**404** | The requested resource was not found. |  -  |
**409** | The webhook is disabled. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **trigger_webhook_legacy**
> WebhookTriggerResponse trigger_webhook_legacy(webhook_id, request_body=request_body)

Trigger a workflow via its webhook (legacy URL)

Legacy trigger URL, functionally identical to
`POST /api/webhooks/{webhookId}/trigger`. Retained for existing
deployments that stored only the webhook id.


### Example

* Api Key Authentication (ApiKeyHeader):
* Api Key Authentication (WebhookSignature):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.webhook_trigger_response import WebhookTriggerResponse
from braidrun_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://braidrun.com
# See configuration.py for a list of all supported configuration parameters.
configuration = braidrun_sdk.Configuration(
    host = "https://braidrun.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyHeader
configuration.api_key['ApiKeyHeader'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyHeader'] = 'Bearer'

# Configure API key authorization: WebhookSignature
configuration.api_key['WebhookSignature'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['WebhookSignature'] = 'Bearer'

# Configure Bearer authorization (dyk_<id>_<secret>): ApiKeyAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Configure API key authorization: ApiKeyQuery
configuration.api_key['ApiKeyQuery'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyQuery'] = 'Bearer'

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookTriggersApi(api_client)
    webhook_id = 'webhook_id_example' # str | The webhook id.
    request_body = None # Dict[str, object] |  (optional)

    try:
        # Trigger a workflow via its webhook (legacy URL)
        api_response = api_instance.trigger_webhook_legacy(webhook_id, request_body=request_body)
        print("The response of WebhookTriggersApi->trigger_webhook_legacy:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookTriggersApi->trigger_webhook_legacy: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhook_id** | **str**| The webhook id. | 
 **request_body** | [**Dict[str, object]**](object.md)|  | [optional] 

### Return type

[**WebhookTriggerResponse**](WebhookTriggerResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [WebhookSignature](../README.md#WebhookSignature), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Workflow execution started. |  -  |
**400** | Invalid JSON payload. |  -  |
**401** | Invalid credentials for this webhook. |  -  |
**403** | The request&#39;s source IP is not in the webhook&#39;s allow-list. |  -  |
**404** | The requested resource was not found. |  -  |
**409** | The webhook is disabled. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

