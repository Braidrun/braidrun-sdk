# ApprovalDecisionRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Comment** | Pointer to **NullableString** |  | [optional] 
**EditedItems** | Pointer to **map[string][]interface{}** | Approved item subset keyed by group name. When omitted the engine uses the original items unchanged.  | [optional] 

## Methods

### NewApprovalDecisionRequest

`func NewApprovalDecisionRequest() *ApprovalDecisionRequest`

NewApprovalDecisionRequest instantiates a new ApprovalDecisionRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewApprovalDecisionRequestWithDefaults

`func NewApprovalDecisionRequestWithDefaults() *ApprovalDecisionRequest`

NewApprovalDecisionRequestWithDefaults instantiates a new ApprovalDecisionRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetComment

`func (o *ApprovalDecisionRequest) GetComment() string`

GetComment returns the Comment field if non-nil, zero value otherwise.

### GetCommentOk

`func (o *ApprovalDecisionRequest) GetCommentOk() (*string, bool)`

GetCommentOk returns a tuple with the Comment field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetComment

`func (o *ApprovalDecisionRequest) SetComment(v string)`

SetComment sets Comment field to given value.

### HasComment

`func (o *ApprovalDecisionRequest) HasComment() bool`

HasComment returns a boolean if a field has been set.

### SetCommentNil

`func (o *ApprovalDecisionRequest) SetCommentNil(b bool)`

 SetCommentNil sets the value for Comment to be an explicit nil

### UnsetComment
`func (o *ApprovalDecisionRequest) UnsetComment()`

UnsetComment ensures that no value is present for Comment, not even an explicit nil
### GetEditedItems

`func (o *ApprovalDecisionRequest) GetEditedItems() map[string][]interface{}`

GetEditedItems returns the EditedItems field if non-nil, zero value otherwise.

### GetEditedItemsOk

`func (o *ApprovalDecisionRequest) GetEditedItemsOk() (*map[string][]interface{}, bool)`

GetEditedItemsOk returns a tuple with the EditedItems field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEditedItems

`func (o *ApprovalDecisionRequest) SetEditedItems(v map[string][]interface{})`

SetEditedItems sets EditedItems field to given value.

### HasEditedItems

`func (o *ApprovalDecisionRequest) HasEditedItems() bool`

HasEditedItems returns a boolean if a field has been set.

### SetEditedItemsNil

`func (o *ApprovalDecisionRequest) SetEditedItemsNil(b bool)`

 SetEditedItemsNil sets the value for EditedItems to be an explicit nil

### UnsetEditedItems
`func (o *ApprovalDecisionRequest) UnsetEditedItems()`

UnsetEditedItems ensures that no value is present for EditedItems, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


