# ApprovalReviewableGroup

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** |  | 
**SourceVar** | **string** |  | 
**OutputVar** | **string** |  | 
**Title** | Pointer to **NullableString** |  | [optional] 
**KeyField** | Pointer to **NullableString** |  | [optional] 
**Columns** | Pointer to [**[]ReviewableActionColumnDto**](ReviewableActionColumnDto.md) |  | [optional] 
**Items** | Pointer to **[]interface{}** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional] 
**ItemsCount** | Pointer to **int32** | Row count; preserved even when &#x60;items&#x60; is stripped. | [optional] 
**SourcePath** | Pointer to **NullableString** |  | [optional] 

## Methods

### NewApprovalReviewableGroup

`func NewApprovalReviewableGroup(name string, sourceVar string, outputVar string, ) *ApprovalReviewableGroup`

NewApprovalReviewableGroup instantiates a new ApprovalReviewableGroup object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewApprovalReviewableGroupWithDefaults

`func NewApprovalReviewableGroupWithDefaults() *ApprovalReviewableGroup`

NewApprovalReviewableGroupWithDefaults instantiates a new ApprovalReviewableGroup object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *ApprovalReviewableGroup) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ApprovalReviewableGroup) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ApprovalReviewableGroup) SetName(v string)`

SetName sets Name field to given value.


### GetSourceVar

`func (o *ApprovalReviewableGroup) GetSourceVar() string`

GetSourceVar returns the SourceVar field if non-nil, zero value otherwise.

### GetSourceVarOk

`func (o *ApprovalReviewableGroup) GetSourceVarOk() (*string, bool)`

GetSourceVarOk returns a tuple with the SourceVar field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSourceVar

`func (o *ApprovalReviewableGroup) SetSourceVar(v string)`

SetSourceVar sets SourceVar field to given value.


### GetOutputVar

`func (o *ApprovalReviewableGroup) GetOutputVar() string`

GetOutputVar returns the OutputVar field if non-nil, zero value otherwise.

### GetOutputVarOk

`func (o *ApprovalReviewableGroup) GetOutputVarOk() (*string, bool)`

GetOutputVarOk returns a tuple with the OutputVar field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOutputVar

`func (o *ApprovalReviewableGroup) SetOutputVar(v string)`

SetOutputVar sets OutputVar field to given value.


### GetTitle

`func (o *ApprovalReviewableGroup) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *ApprovalReviewableGroup) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *ApprovalReviewableGroup) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *ApprovalReviewableGroup) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### SetTitleNil

`func (o *ApprovalReviewableGroup) SetTitleNil(b bool)`

 SetTitleNil sets the value for Title to be an explicit nil

### UnsetTitle
`func (o *ApprovalReviewableGroup) UnsetTitle()`

UnsetTitle ensures that no value is present for Title, not even an explicit nil
### GetKeyField

`func (o *ApprovalReviewableGroup) GetKeyField() string`

GetKeyField returns the KeyField field if non-nil, zero value otherwise.

### GetKeyFieldOk

`func (o *ApprovalReviewableGroup) GetKeyFieldOk() (*string, bool)`

GetKeyFieldOk returns a tuple with the KeyField field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKeyField

`func (o *ApprovalReviewableGroup) SetKeyField(v string)`

SetKeyField sets KeyField field to given value.

### HasKeyField

`func (o *ApprovalReviewableGroup) HasKeyField() bool`

HasKeyField returns a boolean if a field has been set.

### SetKeyFieldNil

`func (o *ApprovalReviewableGroup) SetKeyFieldNil(b bool)`

 SetKeyFieldNil sets the value for KeyField to be an explicit nil

### UnsetKeyField
`func (o *ApprovalReviewableGroup) UnsetKeyField()`

UnsetKeyField ensures that no value is present for KeyField, not even an explicit nil
### GetColumns

`func (o *ApprovalReviewableGroup) GetColumns() []ReviewableActionColumnDto`

GetColumns returns the Columns field if non-nil, zero value otherwise.

### GetColumnsOk

`func (o *ApprovalReviewableGroup) GetColumnsOk() (*[]ReviewableActionColumnDto, bool)`

GetColumnsOk returns a tuple with the Columns field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetColumns

`func (o *ApprovalReviewableGroup) SetColumns(v []ReviewableActionColumnDto)`

SetColumns sets Columns field to given value.

### HasColumns

`func (o *ApprovalReviewableGroup) HasColumns() bool`

HasColumns returns a boolean if a field has been set.

### GetItems

`func (o *ApprovalReviewableGroup) GetItems() []interface{}`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *ApprovalReviewableGroup) GetItemsOk() (*[]interface{}, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *ApprovalReviewableGroup) SetItems(v []interface{})`

SetItems sets Items field to given value.

### HasItems

`func (o *ApprovalReviewableGroup) HasItems() bool`

HasItems returns a boolean if a field has been set.

### GetItemsCount

`func (o *ApprovalReviewableGroup) GetItemsCount() int32`

GetItemsCount returns the ItemsCount field if non-nil, zero value otherwise.

### GetItemsCountOk

`func (o *ApprovalReviewableGroup) GetItemsCountOk() (*int32, bool)`

GetItemsCountOk returns a tuple with the ItemsCount field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItemsCount

`func (o *ApprovalReviewableGroup) SetItemsCount(v int32)`

SetItemsCount sets ItemsCount field to given value.

### HasItemsCount

`func (o *ApprovalReviewableGroup) HasItemsCount() bool`

HasItemsCount returns a boolean if a field has been set.

### GetSourcePath

`func (o *ApprovalReviewableGroup) GetSourcePath() string`

GetSourcePath returns the SourcePath field if non-nil, zero value otherwise.

### GetSourcePathOk

`func (o *ApprovalReviewableGroup) GetSourcePathOk() (*string, bool)`

GetSourcePathOk returns a tuple with the SourcePath field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSourcePath

`func (o *ApprovalReviewableGroup) SetSourcePath(v string)`

SetSourcePath sets SourcePath field to given value.

### HasSourcePath

`func (o *ApprovalReviewableGroup) HasSourcePath() bool`

HasSourcePath returns a boolean if a field has been set.

### SetSourcePathNil

`func (o *ApprovalReviewableGroup) SetSourcePathNil(b bool)`

 SetSourcePathNil sets the value for SourcePath to be an explicit nil

### UnsetSourcePath
`func (o *ApprovalReviewableGroup) UnsetSourcePath()`

UnsetSourcePath ensures that no value is present for SourcePath, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


