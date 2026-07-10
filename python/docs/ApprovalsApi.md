# braidrun_sdk.ApprovalsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**approve_approval**](ApprovalsApi.md#approve_approval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval
[**get_approval**](ApprovalsApi.md#get_approval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval
[**list_approvals**](ApprovalsApi.md#list_approvals) | **GET** /api/v1/approvals | List approvals
[**list_execution_approvals**](ApprovalsApi.md#list_execution_approvals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution
[**reject_approval**](ApprovalsApi.md#reject_approval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval


# **approve_approval**
> ApprovalRecord approve_approval(approval_id, approval_decision_request=approval_decision_request)

Approve an approval

Approves a pending approval. Optionally attaches a comment and an
edited subset of reviewable items.

**Required scope:** `APPROVAL_RESPOND`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.approval_decision_request import ApprovalDecisionRequest
from braidrun_sdk.models.approval_record import ApprovalRecord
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
    api_instance = braidrun_sdk.ApprovalsApi(api_client)
    approval_id = 'approval_id_example' # str | The approval id.
    approval_decision_request = braidrun_sdk.ApprovalDecisionRequest() # ApprovalDecisionRequest |  (optional)

    try:
        # Approve an approval
        api_response = api_instance.approve_approval(approval_id, approval_decision_request=approval_decision_request)
        print("The response of ApprovalsApi->approve_approval:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ApprovalsApi->approve_approval: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approval_id** | **str**| The approval id. | 
 **approval_decision_request** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Approval recorded. |  -  |
**400** | The request was malformed or failed validation. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_approval**
> ApprovalRecord get_approval(approval_id)

Get a single approval

Returns one approval with its full `reviewableGroups[].items` payload.

**Required scope:** `APPROVAL_RESPOND`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.approval_record import ApprovalRecord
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
    api_instance = braidrun_sdk.ApprovalsApi(api_client)
    approval_id = 'approval_id_example' # str | The approval id.

    try:
        # Get a single approval
        api_response = api_instance.get_approval(approval_id)
        print("The response of ApprovalsApi->get_approval:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ApprovalsApi->get_approval: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approval_id** | **str**| The approval id. | 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Approval found. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_approvals**
> ApprovalListResponse list_approvals(status=status, page=page, size=size)

List approvals

Lists approvals the caller may see. Item-level review data is stripped
from the list response to keep it small; fetch a single approval to
get the full `reviewableGroups[].items`.

**Required scope:** `APPROVAL_RESPOND`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.approval_list_response import ApprovalListResponse
from braidrun_sdk.models.approval_status_enum import ApprovalStatusEnum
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
    api_instance = braidrun_sdk.ApprovalsApi(api_client)
    status = braidrun_sdk.ApprovalStatusEnum() # ApprovalStatusEnum | Filter by approval status (e.g. `PENDING`). (optional)
    page = 56 # int | 1-based page number. Omit for the un-paginated response. (optional)
    size = 56 # int | Page size. Omit for the un-paginated response. (optional)

    try:
        # List approvals
        api_response = api_instance.list_approvals(status=status, page=page, size=size)
        print("The response of ApprovalsApi->list_approvals:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ApprovalsApi->list_approvals: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**ApprovalStatusEnum**](.md)| Filter by approval status (e.g. &#x60;PENDING&#x60;). | [optional] 
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Approvals listed successfully. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_execution_approvals**
> ApprovalListResponse list_execution_approvals(execution_id, page=page, size=size)

List approvals for one execution

Lists the approvals raised by a single execution. As with the top-level
list, item-level review data is stripped.

**Required scope:** `APPROVAL_RESPOND`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.approval_list_response import ApprovalListResponse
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
    api_instance = braidrun_sdk.ApprovalsApi(api_client)
    execution_id = 'execution_id_example' # str | The execution whose approvals should be listed.
    page = 56 # int | 1-based page number. Omit for the un-paginated response. (optional)
    size = 56 # int | Page size. Omit for the un-paginated response. (optional)

    try:
        # List approvals for one execution
        api_response = api_instance.list_execution_approvals(execution_id, page=page, size=size)
        print("The response of ApprovalsApi->list_execution_approvals:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ApprovalsApi->list_execution_approvals: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **execution_id** | **str**| The execution whose approvals should be listed. | 
 **page** | **int**| 1-based page number. Omit for the un-paginated response. | [optional] 
 **size** | **int**| Page size. Omit for the un-paginated response. | [optional] 

### Return type

[**ApprovalListResponse**](ApprovalListResponse.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Approvals listed successfully. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reject_approval**
> ApprovalRecord reject_approval(approval_id, approval_decision_request=approval_decision_request)

Reject an approval

Rejects a pending approval, optionally attaching a comment.

**Required scope:** `APPROVAL_RESPOND`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.approval_decision_request import ApprovalDecisionRequest
from braidrun_sdk.models.approval_record import ApprovalRecord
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
    api_instance = braidrun_sdk.ApprovalsApi(api_client)
    approval_id = 'approval_id_example' # str | The approval id.
    approval_decision_request = braidrun_sdk.ApprovalDecisionRequest() # ApprovalDecisionRequest |  (optional)

    try:
        # Reject an approval
        api_response = api_instance.reject_approval(approval_id, approval_decision_request=approval_decision_request)
        print("The response of ApprovalsApi->reject_approval:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ApprovalsApi->reject_approval: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **approval_id** | **str**| The approval id. | 
 **approval_decision_request** | [**ApprovalDecisionRequest**](ApprovalDecisionRequest.md)|  | [optional] 

### Return type

[**ApprovalRecord**](ApprovalRecord.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Rejection recorded. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

