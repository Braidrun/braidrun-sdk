# ModuleOutputSpecDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** |  | 
**Type** | Pointer to **string** |  | [optional] [default to "string"]
**Description** | Pointer to **NullableString** |  | [optional] 
**Source** | **string** |  | 

## Methods

### NewModuleOutputSpecDto

`func NewModuleOutputSpecDto(name string, source string, ) *ModuleOutputSpecDto`

NewModuleOutputSpecDto instantiates a new ModuleOutputSpecDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewModuleOutputSpecDtoWithDefaults

`func NewModuleOutputSpecDtoWithDefaults() *ModuleOutputSpecDto`

NewModuleOutputSpecDtoWithDefaults instantiates a new ModuleOutputSpecDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *ModuleOutputSpecDto) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ModuleOutputSpecDto) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ModuleOutputSpecDto) SetName(v string)`

SetName sets Name field to given value.


### GetType

`func (o *ModuleOutputSpecDto) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *ModuleOutputSpecDto) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *ModuleOutputSpecDto) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *ModuleOutputSpecDto) HasType() bool`

HasType returns a boolean if a field has been set.

### GetDescription

`func (o *ModuleOutputSpecDto) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *ModuleOutputSpecDto) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *ModuleOutputSpecDto) SetDescription(v string)`

SetDescription sets Description field to given value.

### HasDescription

`func (o *ModuleOutputSpecDto) HasDescription() bool`

HasDescription returns a boolean if a field has been set.

### SetDescriptionNil

`func (o *ModuleOutputSpecDto) SetDescriptionNil(b bool)`

 SetDescriptionNil sets the value for Description to be an explicit nil

### UnsetDescription
`func (o *ModuleOutputSpecDto) UnsetDescription()`

UnsetDescription ensures that no value is present for Description, not even an explicit nil
### GetSource

`func (o *ModuleOutputSpecDto) GetSource() string`

GetSource returns the Source field if non-nil, zero value otherwise.

### GetSourceOk

`func (o *ModuleOutputSpecDto) GetSourceOk() (*string, bool)`

GetSourceOk returns a tuple with the Source field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSource

`func (o *ModuleOutputSpecDto) SetSource(v string)`

SetSource sets Source field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


