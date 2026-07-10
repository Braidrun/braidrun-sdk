# WebhookRegistration

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**WorkflowId** | **string** |  | 
**OwnerId** | **string** |  | 
**Name** | **string** |  | 
**Description** | Pointer to **NullableString** |  | [optional] 
**SecretKey** | Pointer to **NullableString** | Legacy HMAC-SHA256 shared secret (null for API-key webhooks). | [optional] 
**ApiKeyId** | Pointer to **NullableString** | Id of the bound API key. Trigger requests authenticate as this key (which must carry scope &#x60;WEBHOOK_TRIGGER&#x60;). Null &#x3D; legacy HMAC mode.  | [optional] 
**Enabled** | **bool** |  | 
**AllowedSourceIps** | Pointer to **[]string** | Source IP allow-list (exact IPs or CIDR ranges). Empty &#x3D; no restriction. | [optional] 
**VariableMapping** | Pointer to **map[string]string** | Maps payload fields to workflow input variables. | [optional] 
**CreatedAt** | Pointer to **int64** |  | [optional] 
**UpdatedAt** | Pointer to **int64** |  | [optional] 
**LastTriggeredAt** | Pointer to **NullableInt64** |  | [optional] 
**TriggerCount** | Pointer to **int64** |  | [optional] 

## Methods

### NewWebhookRegistration

`func NewWebhookRegistration(id string, workflowId string, ownerId string, name string, enabled bool, ) *WebhookRegistration`

NewWebhookRegistration instantiates a new WebhookRegistration object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebhookRegistrationWithDefaults

`func NewWebhookRegistrationWithDefaults() *WebhookRegistration`

NewWebhookRegistrationWithDefaults instantiates a new WebhookRegistration object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *WebhookRegistration) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *WebhookRegistration) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *WebhookRegistration) SetId(v string)`

SetId sets Id field to given value.


### GetWorkflowId

`func (o *WebhookRegistration) GetWorkflowId() string`

GetWorkflowId returns the WorkflowId field if non-nil, zero value otherwise.

### GetWorkflowIdOk

`func (o *WebhookRegistration) GetWorkflowIdOk() (*string, bool)`

GetWorkflowIdOk returns a tuple with the WorkflowId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflowId

`func (o *WebhookRegistration) SetWorkflowId(v string)`

SetWorkflowId sets WorkflowId field to given value.


### GetOwnerId

`func (o *WebhookRegistration) GetOwnerId() string`

GetOwnerId returns the OwnerId field if non-nil, zero value otherwise.

### GetOwnerIdOk

`func (o *WebhookRegistration) GetOwnerIdOk() (*string, bool)`

GetOwnerIdOk returns a tuple with the OwnerId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOwnerId

`func (o *WebhookRegistration) SetOwnerId(v string)`

SetOwnerId sets OwnerId field to given value.


### GetName

`func (o *WebhookRegistration) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *WebhookRegistration) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *WebhookRegistration) SetName(v string)`

SetName sets Name field to given value.


### GetDescription

`func (o *WebhookRegistration) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *WebhookRegistration) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *WebhookRegistration) SetDescription(v string)`

SetDescription sets Description field to given value.

### HasDescription

`func (o *WebhookRegistration) HasDescription() bool`

HasDescription returns a boolean if a field has been set.

### SetDescriptionNil

`func (o *WebhookRegistration) SetDescriptionNil(b bool)`

 SetDescriptionNil sets the value for Description to be an explicit nil

### UnsetDescription
`func (o *WebhookRegistration) UnsetDescription()`

UnsetDescription ensures that no value is present for Description, not even an explicit nil
### GetSecretKey

`func (o *WebhookRegistration) GetSecretKey() string`

GetSecretKey returns the SecretKey field if non-nil, zero value otherwise.

### GetSecretKeyOk

`func (o *WebhookRegistration) GetSecretKeyOk() (*string, bool)`

GetSecretKeyOk returns a tuple with the SecretKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSecretKey

`func (o *WebhookRegistration) SetSecretKey(v string)`

SetSecretKey sets SecretKey field to given value.

### HasSecretKey

`func (o *WebhookRegistration) HasSecretKey() bool`

HasSecretKey returns a boolean if a field has been set.

### SetSecretKeyNil

`func (o *WebhookRegistration) SetSecretKeyNil(b bool)`

 SetSecretKeyNil sets the value for SecretKey to be an explicit nil

### UnsetSecretKey
`func (o *WebhookRegistration) UnsetSecretKey()`

UnsetSecretKey ensures that no value is present for SecretKey, not even an explicit nil
### GetApiKeyId

`func (o *WebhookRegistration) GetApiKeyId() string`

GetApiKeyId returns the ApiKeyId field if non-nil, zero value otherwise.

### GetApiKeyIdOk

`func (o *WebhookRegistration) GetApiKeyIdOk() (*string, bool)`

GetApiKeyIdOk returns a tuple with the ApiKeyId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApiKeyId

`func (o *WebhookRegistration) SetApiKeyId(v string)`

SetApiKeyId sets ApiKeyId field to given value.

### HasApiKeyId

`func (o *WebhookRegistration) HasApiKeyId() bool`

HasApiKeyId returns a boolean if a field has been set.

### SetApiKeyIdNil

`func (o *WebhookRegistration) SetApiKeyIdNil(b bool)`

 SetApiKeyIdNil sets the value for ApiKeyId to be an explicit nil

### UnsetApiKeyId
`func (o *WebhookRegistration) UnsetApiKeyId()`

UnsetApiKeyId ensures that no value is present for ApiKeyId, not even an explicit nil
### GetEnabled

`func (o *WebhookRegistration) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *WebhookRegistration) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *WebhookRegistration) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.


### GetAllowedSourceIps

`func (o *WebhookRegistration) GetAllowedSourceIps() []string`

GetAllowedSourceIps returns the AllowedSourceIps field if non-nil, zero value otherwise.

### GetAllowedSourceIpsOk

`func (o *WebhookRegistration) GetAllowedSourceIpsOk() (*[]string, bool)`

GetAllowedSourceIpsOk returns a tuple with the AllowedSourceIps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAllowedSourceIps

`func (o *WebhookRegistration) SetAllowedSourceIps(v []string)`

SetAllowedSourceIps sets AllowedSourceIps field to given value.

### HasAllowedSourceIps

`func (o *WebhookRegistration) HasAllowedSourceIps() bool`

HasAllowedSourceIps returns a boolean if a field has been set.

### GetVariableMapping

`func (o *WebhookRegistration) GetVariableMapping() map[string]string`

GetVariableMapping returns the VariableMapping field if non-nil, zero value otherwise.

### GetVariableMappingOk

`func (o *WebhookRegistration) GetVariableMappingOk() (*map[string]string, bool)`

GetVariableMappingOk returns a tuple with the VariableMapping field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariableMapping

`func (o *WebhookRegistration) SetVariableMapping(v map[string]string)`

SetVariableMapping sets VariableMapping field to given value.

### HasVariableMapping

`func (o *WebhookRegistration) HasVariableMapping() bool`

HasVariableMapping returns a boolean if a field has been set.

### GetCreatedAt

`func (o *WebhookRegistration) GetCreatedAt() int64`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *WebhookRegistration) GetCreatedAtOk() (*int64, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *WebhookRegistration) SetCreatedAt(v int64)`

SetCreatedAt sets CreatedAt field to given value.

### HasCreatedAt

`func (o *WebhookRegistration) HasCreatedAt() bool`

HasCreatedAt returns a boolean if a field has been set.

### GetUpdatedAt

`func (o *WebhookRegistration) GetUpdatedAt() int64`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### GetUpdatedAtOk

`func (o *WebhookRegistration) GetUpdatedAtOk() (*int64, bool)`

GetUpdatedAtOk returns a tuple with the UpdatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUpdatedAt

`func (o *WebhookRegistration) SetUpdatedAt(v int64)`

SetUpdatedAt sets UpdatedAt field to given value.

### HasUpdatedAt

`func (o *WebhookRegistration) HasUpdatedAt() bool`

HasUpdatedAt returns a boolean if a field has been set.

### GetLastTriggeredAt

`func (o *WebhookRegistration) GetLastTriggeredAt() int64`

GetLastTriggeredAt returns the LastTriggeredAt field if non-nil, zero value otherwise.

### GetLastTriggeredAtOk

`func (o *WebhookRegistration) GetLastTriggeredAtOk() (*int64, bool)`

GetLastTriggeredAtOk returns a tuple with the LastTriggeredAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastTriggeredAt

`func (o *WebhookRegistration) SetLastTriggeredAt(v int64)`

SetLastTriggeredAt sets LastTriggeredAt field to given value.

### HasLastTriggeredAt

`func (o *WebhookRegistration) HasLastTriggeredAt() bool`

HasLastTriggeredAt returns a boolean if a field has been set.

### SetLastTriggeredAtNil

`func (o *WebhookRegistration) SetLastTriggeredAtNil(b bool)`

 SetLastTriggeredAtNil sets the value for LastTriggeredAt to be an explicit nil

### UnsetLastTriggeredAt
`func (o *WebhookRegistration) UnsetLastTriggeredAt()`

UnsetLastTriggeredAt ensures that no value is present for LastTriggeredAt, not even an explicit nil
### GetTriggerCount

`func (o *WebhookRegistration) GetTriggerCount() int64`

GetTriggerCount returns the TriggerCount field if non-nil, zero value otherwise.

### GetTriggerCountOk

`func (o *WebhookRegistration) GetTriggerCountOk() (*int64, bool)`

GetTriggerCountOk returns a tuple with the TriggerCount field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTriggerCount

`func (o *WebhookRegistration) SetTriggerCount(v int64)`

SetTriggerCount sets TriggerCount field to given value.

### HasTriggerCount

`func (o *WebhookRegistration) HasTriggerCount() bool`

HasTriggerCount returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


