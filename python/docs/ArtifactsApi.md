# braidrun_sdk.ArtifactsApi

All URIs are relative to *https://braidrun.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_execution_artifact**](ArtifactsApi.md#get_execution_artifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact&#39;s metadata
[**list_execution_artifacts**](ArtifactsApi.md#list_execution_artifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution


# **get_execution_artifact**
> ArtifactDto get_execution_artifact(id, aid)

Get a single artifact's metadata

Returns metadata for one artifact.

**Required scope:** `ARTIFACT_READ`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.artifact_dto import ArtifactDto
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
    api_instance = braidrun_sdk.ArtifactsApi(api_client)
    id = 'id_example' # str | The execution id.
    aid = 'aid_example' # str | The artifact id.

    try:
        # Get a single artifact's metadata
        api_response = api_instance.get_execution_artifact(id, aid)
        print("The response of ArtifactsApi->get_execution_artifact:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ArtifactsApi->get_execution_artifact: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| The execution id. | 
 **aid** | **str**| The artifact id. | 

### Return type

[**ArtifactDto**](ArtifactDto.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Artifact found. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_execution_artifacts**
> ArtifactListEnvelope list_execution_artifacts(id)

List artifacts produced by an execution

Returns metadata for every artifact produced by the execution. Use the
`downloadUrl` on each artifact to fetch its content.

**Required scope:** `ARTIFACT_READ`.


### Example

* Api Key Authentication (ApiKeyHeader):
* Bearer (dyk_<id>_<secret>) Authentication (ApiKeyAuth):
* Api Key Authentication (ApiKeyQuery):

```python
import braidrun_sdk
from braidrun_sdk.models.artifact_list_envelope import ArtifactListEnvelope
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
    api_instance = braidrun_sdk.ArtifactsApi(api_client)
    id = 'id_example' # str | The execution id.

    try:
        # List artifacts produced by an execution
        api_response = api_instance.list_execution_artifacts(id)
        print("The response of ArtifactsApi->list_execution_artifacts:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ArtifactsApi->list_execution_artifacts: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| The execution id. | 

### Return type

[**ArtifactListEnvelope**](ArtifactListEnvelope.md)

### Authorization

[ApiKeyHeader](../README.md#ApiKeyHeader), [ApiKeyAuth](../README.md#ApiKeyAuth), [ApiKeyQuery](../README.md#ApiKeyQuery)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Artifacts listed successfully. |  -  |
**401** | The API key is missing, invalid, expired, or lacks the required scope. |  -  |
**404** | The requested resource was not found. |  -  |
**429** | Rate limit exceeded. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit - The request limit for the window. <br>  * X-RateLimit-Window - The rate-limit window (e.g. &#x60;1m&#x60;). <br>  |
**500** | An unexpected server error occurred. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

