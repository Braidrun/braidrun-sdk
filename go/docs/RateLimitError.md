# RateLimitError

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Error** | **string** |  | 
**Window** | Pointer to **string** | The rate-limit window (e.g. &#x60;1m&#x60;). | [optional] 
**Limit** | Pointer to **int32** | The request limit for the window. | [optional] 
**RetryAfterSeconds** | Pointer to **int32** | Seconds to wait before retrying. | [optional] 

## Methods

### NewRateLimitError

`func NewRateLimitError(error_ string, ) *RateLimitError`

NewRateLimitError instantiates a new RateLimitError object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRateLimitErrorWithDefaults

`func NewRateLimitErrorWithDefaults() *RateLimitError`

NewRateLimitErrorWithDefaults instantiates a new RateLimitError object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetError

`func (o *RateLimitError) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *RateLimitError) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *RateLimitError) SetError(v string)`

SetError sets Error field to given value.


### GetWindow

`func (o *RateLimitError) GetWindow() string`

GetWindow returns the Window field if non-nil, zero value otherwise.

### GetWindowOk

`func (o *RateLimitError) GetWindowOk() (*string, bool)`

GetWindowOk returns a tuple with the Window field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWindow

`func (o *RateLimitError) SetWindow(v string)`

SetWindow sets Window field to given value.

### HasWindow

`func (o *RateLimitError) HasWindow() bool`

HasWindow returns a boolean if a field has been set.

### GetLimit

`func (o *RateLimitError) GetLimit() int32`

GetLimit returns the Limit field if non-nil, zero value otherwise.

### GetLimitOk

`func (o *RateLimitError) GetLimitOk() (*int32, bool)`

GetLimitOk returns a tuple with the Limit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLimit

`func (o *RateLimitError) SetLimit(v int32)`

SetLimit sets Limit field to given value.

### HasLimit

`func (o *RateLimitError) HasLimit() bool`

HasLimit returns a boolean if a field has been set.

### GetRetryAfterSeconds

`func (o *RateLimitError) GetRetryAfterSeconds() int32`

GetRetryAfterSeconds returns the RetryAfterSeconds field if non-nil, zero value otherwise.

### GetRetryAfterSecondsOk

`func (o *RateLimitError) GetRetryAfterSecondsOk() (*int32, bool)`

GetRetryAfterSecondsOk returns a tuple with the RetryAfterSeconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRetryAfterSeconds

`func (o *RateLimitError) SetRetryAfterSeconds(v int32)`

SetRetryAfterSeconds sets RetryAfterSeconds field to given value.

### HasRetryAfterSeconds

`func (o *RateLimitError) HasRetryAfterSeconds() bool`

HasRetryAfterSeconds returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


