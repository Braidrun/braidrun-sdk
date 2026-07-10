# ApprovalRecord

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**ExecutionId** | **string** |  | 
**WorkflowId** | **string** |  | 
**WorkflowName** | Pointer to **NullableString** |  | [optional] 
**StepName** | **string** |  | 
**OwnerId** | **string** |  | 
**Status** | [**ApprovalStatusEnum**](ApprovalStatusEnum.md) |  | 
**Approvers** | Pointer to **[]string** |  | [optional] 
**ApprovalMessage** | Pointer to **NullableString** |  | [optional] 
**Timeout** | Pointer to **int64** | Timeout in seconds. | [optional] 
**DecidedBy** | Pointer to **NullableString** |  | [optional] 
**DecisionComment** | Pointer to **NullableString** |  | [optional] 
**CreatedAt** | Pointer to **int64** |  | [optional] 
**DecidedAt** | Pointer to **NullableInt64** |  | [optional] 
**ExpiresAt** | Pointer to **int64** |  | [optional] 
**ParentStepPath** | Pointer to **NullableString** |  | [optional] 
**ReviewableGroups** | Pointer to [**[]ApprovalReviewableGroup**](ApprovalReviewableGroup.md) |  | [optional] 
**EditedItems** | Pointer to **map[string][]interface{}** | Approved item subset keyed by group name. | [optional] 

## Methods

### NewApprovalRecord

`func NewApprovalRecord(id string, executionId string, workflowId string, stepName string, ownerId string, status ApprovalStatusEnum, ) *ApprovalRecord`

NewApprovalRecord instantiates a new ApprovalRecord object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewApprovalRecordWithDefaults

`func NewApprovalRecordWithDefaults() *ApprovalRecord`

NewApprovalRecordWithDefaults instantiates a new ApprovalRecord object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *ApprovalRecord) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *ApprovalRecord) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *ApprovalRecord) SetId(v string)`

SetId sets Id field to given value.


### GetExecutionId

`func (o *ApprovalRecord) GetExecutionId() string`

GetExecutionId returns the ExecutionId field if non-nil, zero value otherwise.

### GetExecutionIdOk

`func (o *ApprovalRecord) GetExecutionIdOk() (*string, bool)`

GetExecutionIdOk returns a tuple with the ExecutionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExecutionId

`func (o *ApprovalRecord) SetExecutionId(v string)`

SetExecutionId sets ExecutionId field to given value.


### GetWorkflowId

`func (o *ApprovalRecord) GetWorkflowId() string`

GetWorkflowId returns the WorkflowId field if non-nil, zero value otherwise.

### GetWorkflowIdOk

`func (o *ApprovalRecord) GetWorkflowIdOk() (*string, bool)`

GetWorkflowIdOk returns a tuple with the WorkflowId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflowId

`func (o *ApprovalRecord) SetWorkflowId(v string)`

SetWorkflowId sets WorkflowId field to given value.


### GetWorkflowName

`func (o *ApprovalRecord) GetWorkflowName() string`

GetWorkflowName returns the WorkflowName field if non-nil, zero value otherwise.

### GetWorkflowNameOk

`func (o *ApprovalRecord) GetWorkflowNameOk() (*string, bool)`

GetWorkflowNameOk returns a tuple with the WorkflowName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflowName

`func (o *ApprovalRecord) SetWorkflowName(v string)`

SetWorkflowName sets WorkflowName field to given value.

### HasWorkflowName

`func (o *ApprovalRecord) HasWorkflowName() bool`

HasWorkflowName returns a boolean if a field has been set.

### SetWorkflowNameNil

`func (o *ApprovalRecord) SetWorkflowNameNil(b bool)`

 SetWorkflowNameNil sets the value for WorkflowName to be an explicit nil

### UnsetWorkflowName
`func (o *ApprovalRecord) UnsetWorkflowName()`

UnsetWorkflowName ensures that no value is present for WorkflowName, not even an explicit nil
### GetStepName

`func (o *ApprovalRecord) GetStepName() string`

GetStepName returns the StepName field if non-nil, zero value otherwise.

### GetStepNameOk

`func (o *ApprovalRecord) GetStepNameOk() (*string, bool)`

GetStepNameOk returns a tuple with the StepName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStepName

`func (o *ApprovalRecord) SetStepName(v string)`

SetStepName sets StepName field to given value.


### GetOwnerId

`func (o *ApprovalRecord) GetOwnerId() string`

GetOwnerId returns the OwnerId field if non-nil, zero value otherwise.

### GetOwnerIdOk

`func (o *ApprovalRecord) GetOwnerIdOk() (*string, bool)`

GetOwnerIdOk returns a tuple with the OwnerId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOwnerId

`func (o *ApprovalRecord) SetOwnerId(v string)`

SetOwnerId sets OwnerId field to given value.


### GetStatus

`func (o *ApprovalRecord) GetStatus() ApprovalStatusEnum`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *ApprovalRecord) GetStatusOk() (*ApprovalStatusEnum, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *ApprovalRecord) SetStatus(v ApprovalStatusEnum)`

SetStatus sets Status field to given value.


### GetApprovers

`func (o *ApprovalRecord) GetApprovers() []string`

GetApprovers returns the Approvers field if non-nil, zero value otherwise.

### GetApproversOk

`func (o *ApprovalRecord) GetApproversOk() (*[]string, bool)`

GetApproversOk returns a tuple with the Approvers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovers

`func (o *ApprovalRecord) SetApprovers(v []string)`

SetApprovers sets Approvers field to given value.

### HasApprovers

`func (o *ApprovalRecord) HasApprovers() bool`

HasApprovers returns a boolean if a field has been set.

### GetApprovalMessage

`func (o *ApprovalRecord) GetApprovalMessage() string`

GetApprovalMessage returns the ApprovalMessage field if non-nil, zero value otherwise.

### GetApprovalMessageOk

`func (o *ApprovalRecord) GetApprovalMessageOk() (*string, bool)`

GetApprovalMessageOk returns a tuple with the ApprovalMessage field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovalMessage

`func (o *ApprovalRecord) SetApprovalMessage(v string)`

SetApprovalMessage sets ApprovalMessage field to given value.

### HasApprovalMessage

`func (o *ApprovalRecord) HasApprovalMessage() bool`

HasApprovalMessage returns a boolean if a field has been set.

### SetApprovalMessageNil

`func (o *ApprovalRecord) SetApprovalMessageNil(b bool)`

 SetApprovalMessageNil sets the value for ApprovalMessage to be an explicit nil

### UnsetApprovalMessage
`func (o *ApprovalRecord) UnsetApprovalMessage()`

UnsetApprovalMessage ensures that no value is present for ApprovalMessage, not even an explicit nil
### GetTimeout

`func (o *ApprovalRecord) GetTimeout() int64`

GetTimeout returns the Timeout field if non-nil, zero value otherwise.

### GetTimeoutOk

`func (o *ApprovalRecord) GetTimeoutOk() (*int64, bool)`

GetTimeoutOk returns a tuple with the Timeout field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTimeout

`func (o *ApprovalRecord) SetTimeout(v int64)`

SetTimeout sets Timeout field to given value.

### HasTimeout

`func (o *ApprovalRecord) HasTimeout() bool`

HasTimeout returns a boolean if a field has been set.

### GetDecidedBy

`func (o *ApprovalRecord) GetDecidedBy() string`

GetDecidedBy returns the DecidedBy field if non-nil, zero value otherwise.

### GetDecidedByOk

`func (o *ApprovalRecord) GetDecidedByOk() (*string, bool)`

GetDecidedByOk returns a tuple with the DecidedBy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDecidedBy

`func (o *ApprovalRecord) SetDecidedBy(v string)`

SetDecidedBy sets DecidedBy field to given value.

### HasDecidedBy

`func (o *ApprovalRecord) HasDecidedBy() bool`

HasDecidedBy returns a boolean if a field has been set.

### SetDecidedByNil

`func (o *ApprovalRecord) SetDecidedByNil(b bool)`

 SetDecidedByNil sets the value for DecidedBy to be an explicit nil

### UnsetDecidedBy
`func (o *ApprovalRecord) UnsetDecidedBy()`

UnsetDecidedBy ensures that no value is present for DecidedBy, not even an explicit nil
### GetDecisionComment

`func (o *ApprovalRecord) GetDecisionComment() string`

GetDecisionComment returns the DecisionComment field if non-nil, zero value otherwise.

### GetDecisionCommentOk

`func (o *ApprovalRecord) GetDecisionCommentOk() (*string, bool)`

GetDecisionCommentOk returns a tuple with the DecisionComment field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDecisionComment

`func (o *ApprovalRecord) SetDecisionComment(v string)`

SetDecisionComment sets DecisionComment field to given value.

### HasDecisionComment

`func (o *ApprovalRecord) HasDecisionComment() bool`

HasDecisionComment returns a boolean if a field has been set.

### SetDecisionCommentNil

`func (o *ApprovalRecord) SetDecisionCommentNil(b bool)`

 SetDecisionCommentNil sets the value for DecisionComment to be an explicit nil

### UnsetDecisionComment
`func (o *ApprovalRecord) UnsetDecisionComment()`

UnsetDecisionComment ensures that no value is present for DecisionComment, not even an explicit nil
### GetCreatedAt

`func (o *ApprovalRecord) GetCreatedAt() int64`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *ApprovalRecord) GetCreatedAtOk() (*int64, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *ApprovalRecord) SetCreatedAt(v int64)`

SetCreatedAt sets CreatedAt field to given value.

### HasCreatedAt

`func (o *ApprovalRecord) HasCreatedAt() bool`

HasCreatedAt returns a boolean if a field has been set.

### GetDecidedAt

`func (o *ApprovalRecord) GetDecidedAt() int64`

GetDecidedAt returns the DecidedAt field if non-nil, zero value otherwise.

### GetDecidedAtOk

`func (o *ApprovalRecord) GetDecidedAtOk() (*int64, bool)`

GetDecidedAtOk returns a tuple with the DecidedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDecidedAt

`func (o *ApprovalRecord) SetDecidedAt(v int64)`

SetDecidedAt sets DecidedAt field to given value.

### HasDecidedAt

`func (o *ApprovalRecord) HasDecidedAt() bool`

HasDecidedAt returns a boolean if a field has been set.

### SetDecidedAtNil

`func (o *ApprovalRecord) SetDecidedAtNil(b bool)`

 SetDecidedAtNil sets the value for DecidedAt to be an explicit nil

### UnsetDecidedAt
`func (o *ApprovalRecord) UnsetDecidedAt()`

UnsetDecidedAt ensures that no value is present for DecidedAt, not even an explicit nil
### GetExpiresAt

`func (o *ApprovalRecord) GetExpiresAt() int64`

GetExpiresAt returns the ExpiresAt field if non-nil, zero value otherwise.

### GetExpiresAtOk

`func (o *ApprovalRecord) GetExpiresAtOk() (*int64, bool)`

GetExpiresAtOk returns a tuple with the ExpiresAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExpiresAt

`func (o *ApprovalRecord) SetExpiresAt(v int64)`

SetExpiresAt sets ExpiresAt field to given value.

### HasExpiresAt

`func (o *ApprovalRecord) HasExpiresAt() bool`

HasExpiresAt returns a boolean if a field has been set.

### GetParentStepPath

`func (o *ApprovalRecord) GetParentStepPath() string`

GetParentStepPath returns the ParentStepPath field if non-nil, zero value otherwise.

### GetParentStepPathOk

`func (o *ApprovalRecord) GetParentStepPathOk() (*string, bool)`

GetParentStepPathOk returns a tuple with the ParentStepPath field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetParentStepPath

`func (o *ApprovalRecord) SetParentStepPath(v string)`

SetParentStepPath sets ParentStepPath field to given value.

### HasParentStepPath

`func (o *ApprovalRecord) HasParentStepPath() bool`

HasParentStepPath returns a boolean if a field has been set.

### SetParentStepPathNil

`func (o *ApprovalRecord) SetParentStepPathNil(b bool)`

 SetParentStepPathNil sets the value for ParentStepPath to be an explicit nil

### UnsetParentStepPath
`func (o *ApprovalRecord) UnsetParentStepPath()`

UnsetParentStepPath ensures that no value is present for ParentStepPath, not even an explicit nil
### GetReviewableGroups

`func (o *ApprovalRecord) GetReviewableGroups() []ApprovalReviewableGroup`

GetReviewableGroups returns the ReviewableGroups field if non-nil, zero value otherwise.

### GetReviewableGroupsOk

`func (o *ApprovalRecord) GetReviewableGroupsOk() (*[]ApprovalReviewableGroup, bool)`

GetReviewableGroupsOk returns a tuple with the ReviewableGroups field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReviewableGroups

`func (o *ApprovalRecord) SetReviewableGroups(v []ApprovalReviewableGroup)`

SetReviewableGroups sets ReviewableGroups field to given value.

### HasReviewableGroups

`func (o *ApprovalRecord) HasReviewableGroups() bool`

HasReviewableGroups returns a boolean if a field has been set.

### GetEditedItems

`func (o *ApprovalRecord) GetEditedItems() map[string][]interface{}`

GetEditedItems returns the EditedItems field if non-nil, zero value otherwise.

### GetEditedItemsOk

`func (o *ApprovalRecord) GetEditedItemsOk() (*map[string][]interface{}, bool)`

GetEditedItemsOk returns a tuple with the EditedItems field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEditedItems

`func (o *ApprovalRecord) SetEditedItems(v map[string][]interface{})`

SetEditedItems sets EditedItems field to given value.

### HasEditedItems

`func (o *ApprovalRecord) HasEditedItems() bool`

HasEditedItems returns a boolean if a field has been set.

### SetEditedItemsNil

`func (o *ApprovalRecord) SetEditedItemsNil(b bool)`

 SetEditedItemsNil sets the value for EditedItems to be an explicit nil

### UnsetEditedItems
`func (o *ApprovalRecord) UnsetEditedItems()`

UnsetEditedItems ensures that no value is present for EditedItems, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


