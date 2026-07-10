# ModelRegionRestrictedError

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Error** | **string** |  | 
**Code** | **string** |  | 
**CountryCode** | Pointer to **string** | The ISO country code that triggered the restriction. | [optional] 
**Policy** | Pointer to **string** | The policy that disallows the model. | [optional] 
**SourceUrl** | Pointer to **string** | Reference URL for the policy. | [optional] 

## Methods

### NewModelRegionRestrictedError

`func NewModelRegionRestrictedError(error_ string, code string, ) *ModelRegionRestrictedError`

NewModelRegionRestrictedError instantiates a new ModelRegionRestrictedError object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewModelRegionRestrictedErrorWithDefaults

`func NewModelRegionRestrictedErrorWithDefaults() *ModelRegionRestrictedError`

NewModelRegionRestrictedErrorWithDefaults instantiates a new ModelRegionRestrictedError object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetError

`func (o *ModelRegionRestrictedError) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *ModelRegionRestrictedError) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *ModelRegionRestrictedError) SetError(v string)`

SetError sets Error field to given value.


### GetCode

`func (o *ModelRegionRestrictedError) GetCode() string`

GetCode returns the Code field if non-nil, zero value otherwise.

### GetCodeOk

`func (o *ModelRegionRestrictedError) GetCodeOk() (*string, bool)`

GetCodeOk returns a tuple with the Code field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCode

`func (o *ModelRegionRestrictedError) SetCode(v string)`

SetCode sets Code field to given value.


### GetCountryCode

`func (o *ModelRegionRestrictedError) GetCountryCode() string`

GetCountryCode returns the CountryCode field if non-nil, zero value otherwise.

### GetCountryCodeOk

`func (o *ModelRegionRestrictedError) GetCountryCodeOk() (*string, bool)`

GetCountryCodeOk returns a tuple with the CountryCode field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCountryCode

`func (o *ModelRegionRestrictedError) SetCountryCode(v string)`

SetCountryCode sets CountryCode field to given value.

### HasCountryCode

`func (o *ModelRegionRestrictedError) HasCountryCode() bool`

HasCountryCode returns a boolean if a field has been set.

### GetPolicy

`func (o *ModelRegionRestrictedError) GetPolicy() string`

GetPolicy returns the Policy field if non-nil, zero value otherwise.

### GetPolicyOk

`func (o *ModelRegionRestrictedError) GetPolicyOk() (*string, bool)`

GetPolicyOk returns a tuple with the Policy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPolicy

`func (o *ModelRegionRestrictedError) SetPolicy(v string)`

SetPolicy sets Policy field to given value.

### HasPolicy

`func (o *ModelRegionRestrictedError) HasPolicy() bool`

HasPolicy returns a boolean if a field has been set.

### GetSourceUrl

`func (o *ModelRegionRestrictedError) GetSourceUrl() string`

GetSourceUrl returns the SourceUrl field if non-nil, zero value otherwise.

### GetSourceUrlOk

`func (o *ModelRegionRestrictedError) GetSourceUrlOk() (*string, bool)`

GetSourceUrlOk returns a tuple with the SourceUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSourceUrl

`func (o *ModelRegionRestrictedError) SetSourceUrl(v string)`

SetSourceUrl sets SourceUrl field to given value.

### HasSourceUrl

`func (o *ModelRegionRestrictedError) HasSourceUrl() bool`

HasSourceUrl returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


