# braidrun_sdk.WebhookManagementApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create_webhook**](WebhookManagementApi.md#create_webhook) | **POST** /api/webhooks | Create a webhook
[**delete_webhook**](WebhookManagementApi.md#delete_webhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
[**get_webhook**](WebhookManagementApi.md#get_webhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
[**get_webhook_stats**](WebhookManagementApi.md#get_webhook_stats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
[**list_webhooks**](WebhookManagementApi.md#list_webhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks
[**list_workflow_webhooks**](WebhookManagementApi.md#list_workflow_webhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks
[**update_webhook**](WebhookManagementApi.md#update_webhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook


# **create_webhook**
> WebhookRegistration create_webhook(create_webhook_request)

Create a webhook

Creates a webhook registration bound to a workflow. Prefer binding the
webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.

May be rejected by plan/quota feature gates (`402`/`403`).


### Example

* Bearer Authentication (SessionAuth):

```python
import braidrun_sdk
from braidrun_sdk.models.create_webhook_request import CreateWebhookRequest
from braidrun_sdk.models.webhook_registration import WebhookRegistration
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

# Configure Bearer authorization: SessionAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookManagementApi(api_client)
    create_webhook_request = braidrun_sdk.CreateWebhookRequest() # CreateWebhookRequest | 

    try:
        # Create a webhook
        api_response = api_instance.create_webhook(create_webhook_request)
        print("The response of WebhookManagementApi->create_webhook:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookManagementApi->create_webhook: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **create_webhook_request** | [**CreateWebhookRequest**](CreateWebhookRequest.md)|  | 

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
**201** | Webhook created. |  -  |
**400** | The request was malformed or failed validation. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**402** | The account&#39;s plan does not permit creating more webhooks. |  -  |
**403** | This feature is not available for the account. |  -  |
**404** | The requested resource was not found. |  -  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **delete_webhook**
> delete_webhook(webhook_id)

Delete a webhook

### Example

* Bearer Authentication (SessionAuth):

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

# Configure Bearer authorization: SessionAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookManagementApi(api_client)
    webhook_id = 'webhook_id_example' # str | The webhook id.

    try:
        # Delete a webhook
        api_instance.delete_webhook(webhook_id)
    except Exception as e:
        print("Exception when calling WebhookManagementApi->delete_webhook: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhook_id** | **str**| The webhook id. | 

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
**204** | Webhook deleted. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_webhook**
> WebhookRegistration get_webhook(webhook_id)

Get a webhook by id

### Example

* Bearer Authentication (SessionAuth):

```python
import braidrun_sdk
from braidrun_sdk.models.webhook_registration import WebhookRegistration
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

# Configure Bearer authorization: SessionAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookManagementApi(api_client)
    webhook_id = 'webhook_id_example' # str | The webhook id.

    try:
        # Get a webhook by id
        api_response = api_instance.get_webhook(webhook_id)
        print("The response of WebhookManagementApi->get_webhook:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookManagementApi->get_webhook: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhook_id** | **str**| The webhook id. | 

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
**200** | Webhook found. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_webhook_stats**
> WebhookStatsResponse get_webhook_stats(webhook_id, range=range, granularity=granularity)

Get delivery statistics for a webhook

Returns time-bucketed delivery statistics (success/failure counts,
latency percentiles, breakdowns) for a single webhook.


### Example

* Bearer Authentication (SessionAuth):

```python
import braidrun_sdk
from braidrun_sdk.models.webhook_stats_response import WebhookStatsResponse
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

# Configure Bearer authorization: SessionAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookManagementApi(api_client)
    webhook_id = 'webhook_id_example' # str | The webhook id.
    range = 7d # str | Time window to report over. Defaults to `7d`. (optional) (default to 7d)
    granularity = 'granularity_example' # str | Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise.  (optional)

    try:
        # Get delivery statistics for a webhook
        api_response = api_instance.get_webhook_stats(webhook_id, range=range, granularity=granularity)
        print("The response of WebhookManagementApi->get_webhook_stats:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookManagementApi->get_webhook_stats: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhook_id** | **str**| The webhook id. | 
 **range** | **str**| Time window to report over. Defaults to &#x60;7d&#x60;. | [optional] [default to 7d]
 **granularity** | **str**| Bucket size. Defaults to &#x60;hour&#x60; for the &#x60;24h&#x60; range and &#x60;day&#x60; otherwise.  | [optional] 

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
**200** | Statistics returned. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_webhooks**
> ListWebhooks200Response list_webhooks(page=page, size=size)

List the caller's webhooks

Lists every webhook registration owned by the caller.

* Without `page`/`size` the response is a bare array of webhooks.
* With `page`/`size` the response is a page envelope.


### Example

* Bearer Authentication (SessionAuth):

```python
import braidrun_sdk
from braidrun_sdk.models.list_webhooks200_response import ListWebhooks200Response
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

# Configure Bearer authorization: SessionAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookManagementApi(api_client)
    page = 56 # int | 1-based page number. Omit for the un-paginated response. (optional)
    size = 56 # int | Page size. Omit for the un-paginated response. (optional)

    try:
        # List the caller's webhooks
        api_response = api_instance.list_webhooks(page=page, size=size)
        print("The response of WebhookManagementApi->list_webhooks:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookManagementApi->list_webhooks: %s\n" % e)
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

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Webhooks listed successfully. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_workflow_webhooks**
> ListWebhooks200Response list_workflow_webhooks(workflow_id, page=page, size=size)

List a workflow's webhooks

Lists the webhooks registered against a single workflow.

* Without `page`/`size` the response is a bare array of webhooks.
* With `page`/`size` the response is a page envelope.


### Example

* Bearer Authentication (SessionAuth):

```python
import braidrun_sdk
from braidrun_sdk.models.list_webhooks200_response import ListWebhooks200Response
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

# Configure Bearer authorization: SessionAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookManagementApi(api_client)
    workflow_id = 'workflow_id_example' # str | The workflow id.
    page = 56 # int | 1-based page number. Omit for the un-paginated response. (optional)
    size = 56 # int | Page size. Omit for the un-paginated response. (optional)

    try:
        # List a workflow's webhooks
        api_response = api_instance.list_workflow_webhooks(workflow_id, page=page, size=size)
        print("The response of WebhookManagementApi->list_workflow_webhooks:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookManagementApi->list_workflow_webhooks: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **workflow_id** | **str**| The workflow id. | 
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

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
**200** | Webhooks listed successfully. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update_webhook**
> WebhookRegistration update_webhook(webhook_id, update_webhook_request)

Update a webhook

Updates a webhook. Only the fields present in the request body are
changed. Set `clearApiKeyId: true` to detach a bound API key and fall
back to legacy HMAC auth.


### Example

* Bearer Authentication (SessionAuth):

```python
import braidrun_sdk
from braidrun_sdk.models.update_webhook_request import UpdateWebhookRequest
from braidrun_sdk.models.webhook_registration import WebhookRegistration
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

# Configure Bearer authorization: SessionAuth
configuration = braidrun_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with braidrun_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = braidrun_sdk.WebhookManagementApi(api_client)
    webhook_id = 'webhook_id_example' # str | The webhook id.
    update_webhook_request = braidrun_sdk.UpdateWebhookRequest() # UpdateWebhookRequest | 

    try:
        # Update a webhook
        api_response = api_instance.update_webhook(webhook_id, update_webhook_request)
        print("The response of WebhookManagementApi->update_webhook:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling WebhookManagementApi->update_webhook: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhook_id** | **str**| The webhook id. | 
 **update_webhook_request** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md)|  | 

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
**200** | Webhook updated. |  -  |
**400** | The request was malformed or failed validation. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

