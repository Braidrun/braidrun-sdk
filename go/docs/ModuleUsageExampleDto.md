# ModuleUsageExampleDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Title** | **string** |  | 
**Inputs** | Pointer to **map[string]string** | A map of string keys to string values. | [optional] 
**Description** | Pointer to **NullableString** |  | [optional] 

## Methods

### NewModuleUsageExampleDto

`func NewModuleUsageExampleDto(title string, ) *ModuleUsageExampleDto`

NewModuleUsageExampleDto instantiates a new ModuleUsageExampleDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewModuleUsageExampleDtoWithDefaults

`func NewModuleUsageExampleDtoWithDefaults() *ModuleUsageExampleDto`

NewModuleUsageExampleDtoWithDefaults instantiates a new ModuleUsageExampleDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTitle

`func (o *ModuleUsageExampleDto) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *ModuleUsageExampleDto) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *ModuleUsageExampleDto) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetInputs

`func (o *ModuleUsageExampleDto) GetInputs() map[string]string`

GetInputs returns the Inputs field if non-nil, zero value otherwise.

### GetInputsOk

`func (o *ModuleUsageExampleDto) GetInputsOk() (*map[string]string, bool)`

GetInputsOk returns a tuple with the Inputs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInputs

`func (o *ModuleUsageExampleDto) SetInputs(v map[string]string)`

SetInputs sets Inputs field to given value.

### HasInputs

`func (o *ModuleUsageExampleDto) HasInputs() bool`

HasInputs returns a boolean if a field has been set.

### GetDescription

`func (o *ModuleUsageExampleDto) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *ModuleUsageExampleDto) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *ModuleUsageExampleDto) SetDescription(v string)`

SetDescription sets Description field to given value.

### HasDescription

`func (o *ModuleUsageExampleDto) HasDescription() bool`

HasDescription returns a boolean if a field has been set.

### SetDescriptionNil

`func (o *ModuleUsageExampleDto) SetDescriptionNil(b bool)`

 SetDescriptionNil sets the value for Description to be an explicit nil

### UnsetDescription
`func (o *ModuleUsageExampleDto) UnsetDescription()`

UnsetDescription ensures that no value is present for Description, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


