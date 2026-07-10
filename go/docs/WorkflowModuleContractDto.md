# WorkflowModuleContractDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Enabled** | Pointer to **bool** |  | [optional] 
**DisplayName** | Pointer to **NullableString** |  | [optional] 
**Description** | Pointer to **NullableString** |  | [optional] 
**Category** | Pointer to **NullableString** |  | [optional] 
**Icon** | Pointer to **NullableString** |  | [optional] 
**Tags** | Pointer to **[]string** |  | [optional] 
**Inputs** | Pointer to [**[]ModuleInputSpecDto**](ModuleInputSpecDto.md) |  | [optional] 
**Outputs** | Pointer to [**[]ModuleOutputSpecDto**](ModuleOutputSpecDto.md) |  | [optional] 
**ContractVersion** | Pointer to **string** |  | [optional] 
**Deprecated** | Pointer to **bool** |  | [optional] 
**DeprecationNote** | Pointer to **NullableString** |  | [optional] 
**Examples** | Pointer to [**[]ModuleUsageExampleDto**](ModuleUsageExampleDto.md) |  | [optional] 

## Methods

### NewWorkflowModuleContractDto

`func NewWorkflowModuleContractDto() *WorkflowModuleContractDto`

NewWorkflowModuleContractDto instantiates a new WorkflowModuleContractDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWorkflowModuleContractDtoWithDefaults

`func NewWorkflowModuleContractDtoWithDefaults() *WorkflowModuleContractDto`

NewWorkflowModuleContractDtoWithDefaults instantiates a new WorkflowModuleContractDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetEnabled

`func (o *WorkflowModuleContractDto) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *WorkflowModuleContractDto) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *WorkflowModuleContractDto) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.

### HasEnabled

`func (o *WorkflowModuleContractDto) HasEnabled() bool`

HasEnabled returns a boolean if a field has been set.

### GetDisplayName

`func (o *WorkflowModuleContractDto) GetDisplayName() string`

GetDisplayName returns the DisplayName field if non-nil, zero value otherwise.

### GetDisplayNameOk

`func (o *WorkflowModuleContractDto) GetDisplayNameOk() (*string, bool)`

GetDisplayNameOk returns a tuple with the DisplayName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDisplayName

`func (o *WorkflowModuleContractDto) SetDisplayName(v string)`

SetDisplayName sets DisplayName field to given value.

### HasDisplayName

`func (o *WorkflowModuleContractDto) HasDisplayName() bool`

HasDisplayName returns a boolean if a field has been set.

### SetDisplayNameNil

`func (o *WorkflowModuleContractDto) SetDisplayNameNil(b bool)`

 SetDisplayNameNil sets the value for DisplayName to be an explicit nil

### UnsetDisplayName
`func (o *WorkflowModuleContractDto) UnsetDisplayName()`

UnsetDisplayName ensures that no value is present for DisplayName, not even an explicit nil
### GetDescription

`func (o *WorkflowModuleContractDto) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *WorkflowModuleContractDto) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *WorkflowModuleContractDto) SetDescription(v string)`

SetDescription sets Description field to given value.

### HasDescription

`func (o *WorkflowModuleContractDto) HasDescription() bool`

HasDescription returns a boolean if a field has been set.

### SetDescriptionNil

`func (o *WorkflowModuleContractDto) SetDescriptionNil(b bool)`

 SetDescriptionNil sets the value for Description to be an explicit nil

### UnsetDescription
`func (o *WorkflowModuleContractDto) UnsetDescription()`

UnsetDescription ensures that no value is present for Description, not even an explicit nil
### GetCategory

`func (o *WorkflowModuleContractDto) GetCategory() string`

GetCategory returns the Category field if non-nil, zero value otherwise.

### GetCategoryOk

`func (o *WorkflowModuleContractDto) GetCategoryOk() (*string, bool)`

GetCategoryOk returns a tuple with the Category field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCategory

`func (o *WorkflowModuleContractDto) SetCategory(v string)`

SetCategory sets Category field to given value.

### HasCategory

`func (o *WorkflowModuleContractDto) HasCategory() bool`

HasCategory returns a boolean if a field has been set.

### SetCategoryNil

`func (o *WorkflowModuleContractDto) SetCategoryNil(b bool)`

 SetCategoryNil sets the value for Category to be an explicit nil

### UnsetCategory
`func (o *WorkflowModuleContractDto) UnsetCategory()`

UnsetCategory ensures that no value is present for Category, not even an explicit nil
### GetIcon

`func (o *WorkflowModuleContractDto) GetIcon() string`

GetIcon returns the Icon field if non-nil, zero value otherwise.

### GetIconOk

`func (o *WorkflowModuleContractDto) GetIconOk() (*string, bool)`

GetIconOk returns a tuple with the Icon field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIcon

`func (o *WorkflowModuleContractDto) SetIcon(v string)`

SetIcon sets Icon field to given value.

### HasIcon

`func (o *WorkflowModuleContractDto) HasIcon() bool`

HasIcon returns a boolean if a field has been set.

### SetIconNil

`func (o *WorkflowModuleContractDto) SetIconNil(b bool)`

 SetIconNil sets the value for Icon to be an explicit nil

### UnsetIcon
`func (o *WorkflowModuleContractDto) UnsetIcon()`

UnsetIcon ensures that no value is present for Icon, not even an explicit nil
### GetTags

`func (o *WorkflowModuleContractDto) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *WorkflowModuleContractDto) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *WorkflowModuleContractDto) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *WorkflowModuleContractDto) HasTags() bool`

HasTags returns a boolean if a field has been set.

### GetInputs

`func (o *WorkflowModuleContractDto) GetInputs() []ModuleInputSpecDto`

GetInputs returns the Inputs field if non-nil, zero value otherwise.

### GetInputsOk

`func (o *WorkflowModuleContractDto) GetInputsOk() (*[]ModuleInputSpecDto, bool)`

GetInputsOk returns a tuple with the Inputs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInputs

`func (o *WorkflowModuleContractDto) SetInputs(v []ModuleInputSpecDto)`

SetInputs sets Inputs field to given value.

### HasInputs

`func (o *WorkflowModuleContractDto) HasInputs() bool`

HasInputs returns a boolean if a field has been set.

### GetOutputs

`func (o *WorkflowModuleContractDto) GetOutputs() []ModuleOutputSpecDto`

GetOutputs returns the Outputs field if non-nil, zero value otherwise.

### GetOutputsOk

`func (o *WorkflowModuleContractDto) GetOutputsOk() (*[]ModuleOutputSpecDto, bool)`

GetOutputsOk returns a tuple with the Outputs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOutputs

`func (o *WorkflowModuleContractDto) SetOutputs(v []ModuleOutputSpecDto)`

SetOutputs sets Outputs field to given value.

### HasOutputs

`func (o *WorkflowModuleContractDto) HasOutputs() bool`

HasOutputs returns a boolean if a field has been set.

### GetContractVersion

`func (o *WorkflowModuleContractDto) GetContractVersion() string`

GetContractVersion returns the ContractVersion field if non-nil, zero value otherwise.

### GetContractVersionOk

`func (o *WorkflowModuleContractDto) GetContractVersionOk() (*string, bool)`

GetContractVersionOk returns a tuple with the ContractVersion field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetContractVersion

`func (o *WorkflowModuleContractDto) SetContractVersion(v string)`

SetContractVersion sets ContractVersion field to given value.

### HasContractVersion

`func (o *WorkflowModuleContractDto) HasContractVersion() bool`

HasContractVersion returns a boolean if a field has been set.

### GetDeprecated

`func (o *WorkflowModuleContractDto) GetDeprecated() bool`

GetDeprecated returns the Deprecated field if non-nil, zero value otherwise.

### GetDeprecatedOk

`func (o *WorkflowModuleContractDto) GetDeprecatedOk() (*bool, bool)`

GetDeprecatedOk returns a tuple with the Deprecated field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDeprecated

`func (o *WorkflowModuleContractDto) SetDeprecated(v bool)`

SetDeprecated sets Deprecated field to given value.

### HasDeprecated

`func (o *WorkflowModuleContractDto) HasDeprecated() bool`

HasDeprecated returns a boolean if a field has been set.

### GetDeprecationNote

`func (o *WorkflowModuleContractDto) GetDeprecationNote() string`

GetDeprecationNote returns the DeprecationNote field if non-nil, zero value otherwise.

### GetDeprecationNoteOk

`func (o *WorkflowModuleContractDto) GetDeprecationNoteOk() (*string, bool)`

GetDeprecationNoteOk returns a tuple with the DeprecationNote field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDeprecationNote

`func (o *WorkflowModuleContractDto) SetDeprecationNote(v string)`

SetDeprecationNote sets DeprecationNote field to given value.

### HasDeprecationNote

`func (o *WorkflowModuleContractDto) HasDeprecationNote() bool`

HasDeprecationNote returns a boolean if a field has been set.

### SetDeprecationNoteNil

`func (o *WorkflowModuleContractDto) SetDeprecationNoteNil(b bool)`

 SetDeprecationNoteNil sets the value for DeprecationNote to be an explicit nil

### UnsetDeprecationNote
`func (o *WorkflowModuleContractDto) UnsetDeprecationNote()`

UnsetDeprecationNote ensures that no value is present for DeprecationNote, not even an explicit nil
### GetExamples

`func (o *WorkflowModuleContractDto) GetExamples() []ModuleUsageExampleDto`

GetExamples returns the Examples field if non-nil, zero value otherwise.

### GetExamplesOk

`func (o *WorkflowModuleContractDto) GetExamplesOk() (*[]ModuleUsageExampleDto, bool)`

GetExamplesOk returns a tuple with the Examples field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExamples

`func (o *WorkflowModuleContractDto) SetExamples(v []ModuleUsageExampleDto)`

SetExamples sets Examples field to given value.

### HasExamples

`func (o *WorkflowModuleContractDto) HasExamples() bool`

HasExamples returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


