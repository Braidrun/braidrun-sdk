# UpdateWebhookRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | Pointer to **NullableString** |  | [optional] 
**Description** | Pointer to **NullableString** |  | [optional] 
**SecretKey** | Pointer to **NullableString** |  | [optional] 
**ApiKeyId** | Pointer to **NullableString** |  | [optional] 
**ClearApiKeyId** | Pointer to **NullableBool** | Pass &#x60;true&#x60; to clear &#x60;apiKeyId&#x60; and switch to legacy HMAC auth. | [optional] 
**Enabled** | Pointer to **NullableBool** |  | [optional] 
**AllowedSourceIps** | Pointer to **[]string** |  | [optional] 
**VariableMapping** | Pointer to **map[string]string** |  | [optional] 

## Methods

### NewUpdateWebhookRequest

`func NewUpdateWebhookRequest() *UpdateWebhookRequest`

NewUpdateWebhookRequest instantiates a new UpdateWebhookRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewUpdateWebhookRequestWithDefaults

`func NewUpdateWebhookRequestWithDefaults() *UpdateWebhookRequest`

NewUpdateWebhookRequestWithDefaults instantiates a new UpdateWebhookRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *UpdateWebhookRequest) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *UpdateWebhookRequest) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *UpdateWebhookRequest) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *UpdateWebhookRequest) HasName() bool`

HasName returns a boolean if a field has been set.

### SetNameNil

`func (o *UpdateWebhookRequest) SetNameNil(b bool)`

 SetNameNil sets the value for Name to be an explicit nil

### UnsetName
`func (o *UpdateWebhookRequest) UnsetName()`

UnsetName ensures that no value is present for Name, not even an explicit nil
### GetDescription

`func (o *UpdateWebhookRequest) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *UpdateWebhookRequest) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *UpdateWebhookRequest) SetDescription(v string)`

SetDescription sets Description field to given value.

### HasDescription

`func (o *UpdateWebhookRequest) HasDescription() bool`

HasDescription returns a boolean if a field has been set.

### SetDescriptionNil

`func (o *UpdateWebhookRequest) SetDescriptionNil(b bool)`

 SetDescriptionNil sets the value for Description to be an explicit nil

### UnsetDescription
`func (o *UpdateWebhookRequest) UnsetDescription()`

UnsetDescription ensures that no value is present for Description, not even an explicit nil
### GetSecretKey

`func (o *UpdateWebhookRequest) GetSecretKey() string`

GetSecretKey returns the SecretKey field if non-nil, zero value otherwise.

### GetSecretKeyOk

`func (o *UpdateWebhookRequest) GetSecretKeyOk() (*string, bool)`

GetSecretKeyOk returns a tuple with the SecretKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSecretKey

`func (o *UpdateWebhookRequest) SetSecretKey(v string)`

SetSecretKey sets SecretKey field to given value.

### HasSecretKey

`func (o *UpdateWebhookRequest) HasSecretKey() bool`

HasSecretKey returns a boolean if a field has been set.

### SetSecretKeyNil

`func (o *UpdateWebhookRequest) SetSecretKeyNil(b bool)`

 SetSecretKeyNil sets the value for SecretKey to be an explicit nil

### UnsetSecretKey
`func (o *UpdateWebhookRequest) UnsetSecretKey()`

UnsetSecretKey ensures that no value is present for SecretKey, not even an explicit nil
### GetApiKeyId

`func (o *UpdateWebhookRequest) GetApiKeyId() string`

GetApiKeyId returns the ApiKeyId field if non-nil, zero value otherwise.

### GetApiKeyIdOk

`func (o *UpdateWebhookRequest) GetApiKeyIdOk() (*string, bool)`

GetApiKeyIdOk returns a tuple with the ApiKeyId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApiKeyId

`func (o *UpdateWebhookRequest) SetApiKeyId(v string)`

SetApiKeyId sets ApiKeyId field to given value.

### HasApiKeyId

`func (o *UpdateWebhookRequest) HasApiKeyId() bool`

HasApiKeyId returns a boolean if a field has been set.

### SetApiKeyIdNil

`func (o *UpdateWebhookRequest) SetApiKeyIdNil(b bool)`

 SetApiKeyIdNil sets the value for ApiKeyId to be an explicit nil

### UnsetApiKeyId
`func (o *UpdateWebhookRequest) UnsetApiKeyId()`

UnsetApiKeyId ensures that no value is present for ApiKeyId, not even an explicit nil
### GetClearApiKeyId

`func (o *UpdateWebhookRequest) GetClearApiKeyId() bool`

GetClearApiKeyId returns the ClearApiKeyId field if non-nil, zero value otherwise.

### GetClearApiKeyIdOk

`func (o *UpdateWebhookRequest) GetClearApiKeyIdOk() (*bool, bool)`

GetClearApiKeyIdOk returns a tuple with the ClearApiKeyId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetClearApiKeyId

`func (o *UpdateWebhookRequest) SetClearApiKeyId(v bool)`

SetClearApiKeyId sets ClearApiKeyId field to given value.

### HasClearApiKeyId

`func (o *UpdateWebhookRequest) HasClearApiKeyId() bool`

HasClearApiKeyId returns a boolean if a field has been set.

### SetClearApiKeyIdNil

`func (o *UpdateWebhookRequest) SetClearApiKeyIdNil(b bool)`

 SetClearApiKeyIdNil sets the value for ClearApiKeyId to be an explicit nil

### UnsetClearApiKeyId
`func (o *UpdateWebhookRequest) UnsetClearApiKeyId()`

UnsetClearApiKeyId ensures that no value is present for ClearApiKeyId, not even an explicit nil
### GetEnabled

`func (o *UpdateWebhookRequest) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *UpdateWebhookRequest) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *UpdateWebhookRequest) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.

### HasEnabled

`func (o *UpdateWebhookRequest) HasEnabled() bool`

HasEnabled returns a boolean if a field has been set.

### SetEnabledNil

`func (o *UpdateWebhookRequest) SetEnabledNil(b bool)`

 SetEnabledNil sets the value for Enabled to be an explicit nil

### UnsetEnabled
`func (o *UpdateWebhookRequest) UnsetEnabled()`

UnsetEnabled ensures that no value is present for Enabled, not even an explicit nil
### GetAllowedSourceIps

`func (o *UpdateWebhookRequest) GetAllowedSourceIps() []string`

GetAllowedSourceIps returns the AllowedSourceIps field if non-nil, zero value otherwise.

### GetAllowedSourceIpsOk

`func (o *UpdateWebhookRequest) GetAllowedSourceIpsOk() (*[]string, bool)`

GetAllowedSourceIpsOk returns a tuple with the AllowedSourceIps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAllowedSourceIps

`func (o *UpdateWebhookRequest) SetAllowedSourceIps(v []string)`

SetAllowedSourceIps sets AllowedSourceIps field to given value.

### HasAllowedSourceIps

`func (o *UpdateWebhookRequest) HasAllowedSourceIps() bool`

HasAllowedSourceIps returns a boolean if a field has been set.

### SetAllowedSourceIpsNil

`func (o *UpdateWebhookRequest) SetAllowedSourceIpsNil(b bool)`

 SetAllowedSourceIpsNil sets the value for AllowedSourceIps to be an explicit nil

### UnsetAllowedSourceIps
`func (o *UpdateWebhookRequest) UnsetAllowedSourceIps()`

UnsetAllowedSourceIps ensures that no value is present for AllowedSourceIps, not even an explicit nil
### GetVariableMapping

`func (o *UpdateWebhookRequest) GetVariableMapping() map[string]string`

GetVariableMapping returns the VariableMapping field if non-nil, zero value otherwise.

### GetVariableMappingOk

`func (o *UpdateWebhookRequest) GetVariableMappingOk() (*map[string]string, bool)`

GetVariableMappingOk returns a tuple with the VariableMapping field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariableMapping

`func (o *UpdateWebhookRequest) SetVariableMapping(v map[string]string)`

SetVariableMapping sets VariableMapping field to given value.

### HasVariableMapping

`func (o *UpdateWebhookRequest) HasVariableMapping() bool`

HasVariableMapping returns a boolean if a field has been set.

### SetVariableMappingNil

`func (o *UpdateWebhookRequest) SetVariableMappingNil(b bool)`

 SetVariableMappingNil sets the value for VariableMapping to be an explicit nil

### UnsetVariableMapping
`func (o *UpdateWebhookRequest) UnsetVariableMapping()`

UnsetVariableMapping ensures that no value is present for VariableMapping, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


