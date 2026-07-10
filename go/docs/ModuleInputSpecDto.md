# ModuleInputSpecDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** |  | 
**Type** | Pointer to **string** |  | [optional] [default to "string"]
**Required** | Pointer to **bool** |  | [optional] 
**Default** | Pointer to **NullableString** |  | [optional] 
**Description** | Pointer to **NullableString** |  | [optional] 
**Example** | Pointer to **NullableString** |  | [optional] 
**MapsToVariable** | Pointer to **NullableString** |  | [optional] 
**AllowedValues** | Pointer to **[]string** |  | [optional] 
**Min** | Pointer to **NullableFloat64** |  | [optional] 
**Max** | Pointer to **NullableFloat64** |  | [optional] 

## Methods

### NewModuleInputSpecDto

`func NewModuleInputSpecDto(name string, ) *ModuleInputSpecDto`

NewModuleInputSpecDto instantiates a new ModuleInputSpecDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewModuleInputSpecDtoWithDefaults

`func NewModuleInputSpecDtoWithDefaults() *ModuleInputSpecDto`

NewModuleInputSpecDtoWithDefaults instantiates a new ModuleInputSpecDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *ModuleInputSpecDto) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ModuleInputSpecDto) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ModuleInputSpecDto) SetName(v string)`

SetName sets Name field to given value.


### GetType

`func (o *ModuleInputSpecDto) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *ModuleInputSpecDto) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *ModuleInputSpecDto) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *ModuleInputSpecDto) HasType() bool`

HasType returns a boolean if a field has been set.

### GetRequired

`func (o *ModuleInputSpecDto) GetRequired() bool`

GetRequired returns the Required field if non-nil, zero value otherwise.

### GetRequiredOk

`func (o *ModuleInputSpecDto) GetRequiredOk() (*bool, bool)`

GetRequiredOk returns a tuple with the Required field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRequired

`func (o *ModuleInputSpecDto) SetRequired(v bool)`

SetRequired sets Required field to given value.

### HasRequired

`func (o *ModuleInputSpecDto) HasRequired() bool`

HasRequired returns a boolean if a field has been set.

### GetDefault

`func (o *ModuleInputSpecDto) GetDefault() string`

GetDefault returns the Default field if non-nil, zero value otherwise.

### GetDefaultOk

`func (o *ModuleInputSpecDto) GetDefaultOk() (*string, bool)`

GetDefaultOk returns a tuple with the Default field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDefault

`func (o *ModuleInputSpecDto) SetDefault(v string)`

SetDefault sets Default field to given value.

### HasDefault

`func (o *ModuleInputSpecDto) HasDefault() bool`

HasDefault returns a boolean if a field has been set.

### SetDefaultNil

`func (o *ModuleInputSpecDto) SetDefaultNil(b bool)`

 SetDefaultNil sets the value for Default to be an explicit nil

### UnsetDefault
`func (o *ModuleInputSpecDto) UnsetDefault()`

UnsetDefault ensures that no value is present for Default, not even an explicit nil
### GetDescription

`func (o *ModuleInputSpecDto) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *ModuleInputSpecDto) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *ModuleInputSpecDto) SetDescription(v string)`

SetDescription sets Description field to given value.

### HasDescription

`func (o *ModuleInputSpecDto) HasDescription() bool`

HasDescription returns a boolean if a field has been set.

### SetDescriptionNil

`func (o *ModuleInputSpecDto) SetDescriptionNil(b bool)`

 SetDescriptionNil sets the value for Description to be an explicit nil

### UnsetDescription
`func (o *ModuleInputSpecDto) UnsetDescription()`

UnsetDescription ensures that no value is present for Description, not even an explicit nil
### GetExample

`func (o *ModuleInputSpecDto) GetExample() string`

GetExample returns the Example field if non-nil, zero value otherwise.

### GetExampleOk

`func (o *ModuleInputSpecDto) GetExampleOk() (*string, bool)`

GetExampleOk returns a tuple with the Example field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExample

`func (o *ModuleInputSpecDto) SetExample(v string)`

SetExample sets Example field to given value.

### HasExample

`func (o *ModuleInputSpecDto) HasExample() bool`

HasExample returns a boolean if a field has been set.

### SetExampleNil

`func (o *ModuleInputSpecDto) SetExampleNil(b bool)`

 SetExampleNil sets the value for Example to be an explicit nil

### UnsetExample
`func (o *ModuleInputSpecDto) UnsetExample()`

UnsetExample ensures that no value is present for Example, not even an explicit nil
### GetMapsToVariable

`func (o *ModuleInputSpecDto) GetMapsToVariable() string`

GetMapsToVariable returns the MapsToVariable field if non-nil, zero value otherwise.

### GetMapsToVariableOk

`func (o *ModuleInputSpecDto) GetMapsToVariableOk() (*string, bool)`

GetMapsToVariableOk returns a tuple with the MapsToVariable field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMapsToVariable

`func (o *ModuleInputSpecDto) SetMapsToVariable(v string)`

SetMapsToVariable sets MapsToVariable field to given value.

### HasMapsToVariable

`func (o *ModuleInputSpecDto) HasMapsToVariable() bool`

HasMapsToVariable returns a boolean if a field has been set.

### SetMapsToVariableNil

`func (o *ModuleInputSpecDto) SetMapsToVariableNil(b bool)`

 SetMapsToVariableNil sets the value for MapsToVariable to be an explicit nil

### UnsetMapsToVariable
`func (o *ModuleInputSpecDto) UnsetMapsToVariable()`

UnsetMapsToVariable ensures that no value is present for MapsToVariable, not even an explicit nil
### GetAllowedValues

`func (o *ModuleInputSpecDto) GetAllowedValues() []string`

GetAllowedValues returns the AllowedValues field if non-nil, zero value otherwise.

### GetAllowedValuesOk

`func (o *ModuleInputSpecDto) GetAllowedValuesOk() (*[]string, bool)`

GetAllowedValuesOk returns a tuple with the AllowedValues field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAllowedValues

`func (o *ModuleInputSpecDto) SetAllowedValues(v []string)`

SetAllowedValues sets AllowedValues field to given value.

### HasAllowedValues

`func (o *ModuleInputSpecDto) HasAllowedValues() bool`

HasAllowedValues returns a boolean if a field has been set.

### SetAllowedValuesNil

`func (o *ModuleInputSpecDto) SetAllowedValuesNil(b bool)`

 SetAllowedValuesNil sets the value for AllowedValues to be an explicit nil

### UnsetAllowedValues
`func (o *ModuleInputSpecDto) UnsetAllowedValues()`

UnsetAllowedValues ensures that no value is present for AllowedValues, not even an explicit nil
### GetMin

`func (o *ModuleInputSpecDto) GetMin() float64`

GetMin returns the Min field if non-nil, zero value otherwise.

### GetMinOk

`func (o *ModuleInputSpecDto) GetMinOk() (*float64, bool)`

GetMinOk returns a tuple with the Min field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMin

`func (o *ModuleInputSpecDto) SetMin(v float64)`

SetMin sets Min field to given value.

### HasMin

`func (o *ModuleInputSpecDto) HasMin() bool`

HasMin returns a boolean if a field has been set.

### SetMinNil

`func (o *ModuleInputSpecDto) SetMinNil(b bool)`

 SetMinNil sets the value for Min to be an explicit nil

### UnsetMin
`func (o *ModuleInputSpecDto) UnsetMin()`

UnsetMin ensures that no value is present for Min, not even an explicit nil
### GetMax

`func (o *ModuleInputSpecDto) GetMax() float64`

GetMax returns the Max field if non-nil, zero value otherwise.

### GetMaxOk

`func (o *ModuleInputSpecDto) GetMaxOk() (*float64, bool)`

GetMaxOk returns a tuple with the Max field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMax

`func (o *ModuleInputSpecDto) SetMax(v float64)`

SetMax sets Max field to given value.

### HasMax

`func (o *ModuleInputSpecDto) HasMax() bool`

HasMax returns a boolean if a field has been set.

### SetMaxNil

`func (o *ModuleInputSpecDto) SetMaxNil(b bool)`

 SetMaxNil sets the value for Max to be an explicit nil

### UnsetMax
`func (o *ModuleInputSpecDto) UnsetMax()`

UnsetMax ensures that no value is present for Max, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


