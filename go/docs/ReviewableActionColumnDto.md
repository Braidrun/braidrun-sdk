# ReviewableActionColumnDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Key** | **string** |  | 
**Label** | Pointer to **NullableString** |  | [optional] 
**Type** | Pointer to **string** |  | [optional] [default to "string"]
**Editable** | Pointer to **bool** |  | [optional] 

## Methods

### NewReviewableActionColumnDto

`func NewReviewableActionColumnDto(key string, ) *ReviewableActionColumnDto`

NewReviewableActionColumnDto instantiates a new ReviewableActionColumnDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewReviewableActionColumnDtoWithDefaults

`func NewReviewableActionColumnDtoWithDefaults() *ReviewableActionColumnDto`

NewReviewableActionColumnDtoWithDefaults instantiates a new ReviewableActionColumnDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKey

`func (o *ReviewableActionColumnDto) GetKey() string`

GetKey returns the Key field if non-nil, zero value otherwise.

### GetKeyOk

`func (o *ReviewableActionColumnDto) GetKeyOk() (*string, bool)`

GetKeyOk returns a tuple with the Key field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKey

`func (o *ReviewableActionColumnDto) SetKey(v string)`

SetKey sets Key field to given value.


### GetLabel

`func (o *ReviewableActionColumnDto) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *ReviewableActionColumnDto) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *ReviewableActionColumnDto) SetLabel(v string)`

SetLabel sets Label field to given value.

### HasLabel

`func (o *ReviewableActionColumnDto) HasLabel() bool`

HasLabel returns a boolean if a field has been set.

### SetLabelNil

`func (o *ReviewableActionColumnDto) SetLabelNil(b bool)`

 SetLabelNil sets the value for Label to be an explicit nil

### UnsetLabel
`func (o *ReviewableActionColumnDto) UnsetLabel()`

UnsetLabel ensures that no value is present for Label, not even an explicit nil
### GetType

`func (o *ReviewableActionColumnDto) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *ReviewableActionColumnDto) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *ReviewableActionColumnDto) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *ReviewableActionColumnDto) HasType() bool`

HasType returns a boolean if a field has been set.

### GetEditable

`func (o *ReviewableActionColumnDto) GetEditable() bool`

GetEditable returns the Editable field if non-nil, zero value otherwise.

### GetEditableOk

`func (o *ReviewableActionColumnDto) GetEditableOk() (*bool, bool)`

GetEditableOk returns a tuple with the Editable field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEditable

`func (o *ReviewableActionColumnDto) SetEditable(v bool)`

SetEditable sets Editable field to given value.

### HasEditable

`func (o *ReviewableActionColumnDto) HasEditable() bool`

HasEditable returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


