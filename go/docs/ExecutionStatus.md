# ExecutionStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ExecutionId** | **string** |  | 
**Status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**WorkflowId** | **string** |  | 
**CurrentStep** | Pointer to **NullableString** |  | [optional] 
**CompletedSteps** | Pointer to **int32** |  | [optional] 
**TotalSteps** | Pointer to **int32** |  | [optional] 
**Progress** | Pointer to **float64** | Fraction complete, 0.0–1.0. | [optional] 
**StartedAt** | **int64** |  | 
**CompletedAt** | Pointer to **NullableInt64** |  | [optional] 
**Error** | Pointer to **NullableString** |  | [optional] 
**StepResults** | Pointer to [**map[string]StepResult**](StepResult.md) | Per-step results keyed by step name. | [optional] 
**RecoveredFailureSteps** | Pointer to **[]string** |  | [optional] 
**DebugState** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**AutoResumeAttemptCount** | Pointer to **int32** |  | [optional] 
**ExecutingOnNode** | Pointer to **NullableString** |  | [optional] 
**LastHeartbeatAt** | Pointer to **NullableInt64** |  | [optional] 
**OwnerId** | Pointer to **NullableString** |  | [optional] 
**ExternalMessages** | Pointer to [**NullableExecutionExternalMessageSummaryDto**](ExecutionExternalMessageSummaryDto.md) |  | [optional] 

## Methods

### NewExecutionStatus

`func NewExecutionStatus(executionId string, status ExecutionStatusEnum, workflowId string, startedAt int64, ) *ExecutionStatus`

NewExecutionStatus instantiates a new ExecutionStatus object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewExecutionStatusWithDefaults

`func NewExecutionStatusWithDefaults() *ExecutionStatus`

NewExecutionStatusWithDefaults instantiates a new ExecutionStatus object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetExecutionId

`func (o *ExecutionStatus) GetExecutionId() string`

GetExecutionId returns the ExecutionId field if non-nil, zero value otherwise.

### GetExecutionIdOk

`func (o *ExecutionStatus) GetExecutionIdOk() (*string, bool)`

GetExecutionIdOk returns a tuple with the ExecutionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExecutionId

`func (o *ExecutionStatus) SetExecutionId(v string)`

SetExecutionId sets ExecutionId field to given value.


### GetStatus

`func (o *ExecutionStatus) GetStatus() ExecutionStatusEnum`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *ExecutionStatus) GetStatusOk() (*ExecutionStatusEnum, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *ExecutionStatus) SetStatus(v ExecutionStatusEnum)`

SetStatus sets Status field to given value.


### GetWorkflowId

`func (o *ExecutionStatus) GetWorkflowId() string`

GetWorkflowId returns the WorkflowId field if non-nil, zero value otherwise.

### GetWorkflowIdOk

`func (o *ExecutionStatus) GetWorkflowIdOk() (*string, bool)`

GetWorkflowIdOk returns a tuple with the WorkflowId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflowId

`func (o *ExecutionStatus) SetWorkflowId(v string)`

SetWorkflowId sets WorkflowId field to given value.


### GetCurrentStep

`func (o *ExecutionStatus) GetCurrentStep() string`

GetCurrentStep returns the CurrentStep field if non-nil, zero value otherwise.

### GetCurrentStepOk

`func (o *ExecutionStatus) GetCurrentStepOk() (*string, bool)`

GetCurrentStepOk returns a tuple with the CurrentStep field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCurrentStep

`func (o *ExecutionStatus) SetCurrentStep(v string)`

SetCurrentStep sets CurrentStep field to given value.

### HasCurrentStep

`func (o *ExecutionStatus) HasCurrentStep() bool`

HasCurrentStep returns a boolean if a field has been set.

### SetCurrentStepNil

`func (o *ExecutionStatus) SetCurrentStepNil(b bool)`

 SetCurrentStepNil sets the value for CurrentStep to be an explicit nil

### UnsetCurrentStep
`func (o *ExecutionStatus) UnsetCurrentStep()`

UnsetCurrentStep ensures that no value is present for CurrentStep, not even an explicit nil
### GetCompletedSteps

`func (o *ExecutionStatus) GetCompletedSteps() int32`

GetCompletedSteps returns the CompletedSteps field if non-nil, zero value otherwise.

### GetCompletedStepsOk

`func (o *ExecutionStatus) GetCompletedStepsOk() (*int32, bool)`

GetCompletedStepsOk returns a tuple with the CompletedSteps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCompletedSteps

`func (o *ExecutionStatus) SetCompletedSteps(v int32)`

SetCompletedSteps sets CompletedSteps field to given value.

### HasCompletedSteps

`func (o *ExecutionStatus) HasCompletedSteps() bool`

HasCompletedSteps returns a boolean if a field has been set.

### GetTotalSteps

`func (o *ExecutionStatus) GetTotalSteps() int32`

GetTotalSteps returns the TotalSteps field if non-nil, zero value otherwise.

### GetTotalStepsOk

`func (o *ExecutionStatus) GetTotalStepsOk() (*int32, bool)`

GetTotalStepsOk returns a tuple with the TotalSteps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotalSteps

`func (o *ExecutionStatus) SetTotalSteps(v int32)`

SetTotalSteps sets TotalSteps field to given value.

### HasTotalSteps

`func (o *ExecutionStatus) HasTotalSteps() bool`

HasTotalSteps returns a boolean if a field has been set.

### GetProgress

`func (o *ExecutionStatus) GetProgress() float64`

GetProgress returns the Progress field if non-nil, zero value otherwise.

### GetProgressOk

`func (o *ExecutionStatus) GetProgressOk() (*float64, bool)`

GetProgressOk returns a tuple with the Progress field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProgress

`func (o *ExecutionStatus) SetProgress(v float64)`

SetProgress sets Progress field to given value.

### HasProgress

`func (o *ExecutionStatus) HasProgress() bool`

HasProgress returns a boolean if a field has been set.

### GetStartedAt

`func (o *ExecutionStatus) GetStartedAt() int64`

GetStartedAt returns the StartedAt field if non-nil, zero value otherwise.

### GetStartedAtOk

`func (o *ExecutionStatus) GetStartedAtOk() (*int64, bool)`

GetStartedAtOk returns a tuple with the StartedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStartedAt

`func (o *ExecutionStatus) SetStartedAt(v int64)`

SetStartedAt sets StartedAt field to given value.


### GetCompletedAt

`func (o *ExecutionStatus) GetCompletedAt() int64`

GetCompletedAt returns the CompletedAt field if non-nil, zero value otherwise.

### GetCompletedAtOk

`func (o *ExecutionStatus) GetCompletedAtOk() (*int64, bool)`

GetCompletedAtOk returns a tuple with the CompletedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCompletedAt

`func (o *ExecutionStatus) SetCompletedAt(v int64)`

SetCompletedAt sets CompletedAt field to given value.

### HasCompletedAt

`func (o *ExecutionStatus) HasCompletedAt() bool`

HasCompletedAt returns a boolean if a field has been set.

### SetCompletedAtNil

`func (o *ExecutionStatus) SetCompletedAtNil(b bool)`

 SetCompletedAtNil sets the value for CompletedAt to be an explicit nil

### UnsetCompletedAt
`func (o *ExecutionStatus) UnsetCompletedAt()`

UnsetCompletedAt ensures that no value is present for CompletedAt, not even an explicit nil
### GetError

`func (o *ExecutionStatus) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *ExecutionStatus) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *ExecutionStatus) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *ExecutionStatus) HasError() bool`

HasError returns a boolean if a field has been set.

### SetErrorNil

`func (o *ExecutionStatus) SetErrorNil(b bool)`

 SetErrorNil sets the value for Error to be an explicit nil

### UnsetError
`func (o *ExecutionStatus) UnsetError()`

UnsetError ensures that no value is present for Error, not even an explicit nil
### GetStepResults

`func (o *ExecutionStatus) GetStepResults() map[string]StepResult`

GetStepResults returns the StepResults field if non-nil, zero value otherwise.

### GetStepResultsOk

`func (o *ExecutionStatus) GetStepResultsOk() (*map[string]StepResult, bool)`

GetStepResultsOk returns a tuple with the StepResults field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStepResults

`func (o *ExecutionStatus) SetStepResults(v map[string]StepResult)`

SetStepResults sets StepResults field to given value.

### HasStepResults

`func (o *ExecutionStatus) HasStepResults() bool`

HasStepResults returns a boolean if a field has been set.

### GetRecoveredFailureSteps

`func (o *ExecutionStatus) GetRecoveredFailureSteps() []string`

GetRecoveredFailureSteps returns the RecoveredFailureSteps field if non-nil, zero value otherwise.

### GetRecoveredFailureStepsOk

`func (o *ExecutionStatus) GetRecoveredFailureStepsOk() (*[]string, bool)`

GetRecoveredFailureStepsOk returns a tuple with the RecoveredFailureSteps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecoveredFailureSteps

`func (o *ExecutionStatus) SetRecoveredFailureSteps(v []string)`

SetRecoveredFailureSteps sets RecoveredFailureSteps field to given value.

### HasRecoveredFailureSteps

`func (o *ExecutionStatus) HasRecoveredFailureSteps() bool`

HasRecoveredFailureSteps returns a boolean if a field has been set.

### GetDebugState

`func (o *ExecutionStatus) GetDebugState() map[string]interface{}`

GetDebugState returns the DebugState field if non-nil, zero value otherwise.

### GetDebugStateOk

`func (o *ExecutionStatus) GetDebugStateOk() (*map[string]interface{}, bool)`

GetDebugStateOk returns a tuple with the DebugState field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDebugState

`func (o *ExecutionStatus) SetDebugState(v map[string]interface{})`

SetDebugState sets DebugState field to given value.

### HasDebugState

`func (o *ExecutionStatus) HasDebugState() bool`

HasDebugState returns a boolean if a field has been set.

### SetDebugStateNil

`func (o *ExecutionStatus) SetDebugStateNil(b bool)`

 SetDebugStateNil sets the value for DebugState to be an explicit nil

### UnsetDebugState
`func (o *ExecutionStatus) UnsetDebugState()`

UnsetDebugState ensures that no value is present for DebugState, not even an explicit nil
### GetAutoResumeAttemptCount

`func (o *ExecutionStatus) GetAutoResumeAttemptCount() int32`

GetAutoResumeAttemptCount returns the AutoResumeAttemptCount field if non-nil, zero value otherwise.

### GetAutoResumeAttemptCountOk

`func (o *ExecutionStatus) GetAutoResumeAttemptCountOk() (*int32, bool)`

GetAutoResumeAttemptCountOk returns a tuple with the AutoResumeAttemptCount field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAutoResumeAttemptCount

`func (o *ExecutionStatus) SetAutoResumeAttemptCount(v int32)`

SetAutoResumeAttemptCount sets AutoResumeAttemptCount field to given value.

### HasAutoResumeAttemptCount

`func (o *ExecutionStatus) HasAutoResumeAttemptCount() bool`

HasAutoResumeAttemptCount returns a boolean if a field has been set.

### GetExecutingOnNode

`func (o *ExecutionStatus) GetExecutingOnNode() string`

GetExecutingOnNode returns the ExecutingOnNode field if non-nil, zero value otherwise.

### GetExecutingOnNodeOk

`func (o *ExecutionStatus) GetExecutingOnNodeOk() (*string, bool)`

GetExecutingOnNodeOk returns a tuple with the ExecutingOnNode field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExecutingOnNode

`func (o *ExecutionStatus) SetExecutingOnNode(v string)`

SetExecutingOnNode sets ExecutingOnNode field to given value.

### HasExecutingOnNode

`func (o *ExecutionStatus) HasExecutingOnNode() bool`

HasExecutingOnNode returns a boolean if a field has been set.

### SetExecutingOnNodeNil

`func (o *ExecutionStatus) SetExecutingOnNodeNil(b bool)`

 SetExecutingOnNodeNil sets the value for ExecutingOnNode to be an explicit nil

### UnsetExecutingOnNode
`func (o *ExecutionStatus) UnsetExecutingOnNode()`

UnsetExecutingOnNode ensures that no value is present for ExecutingOnNode, not even an explicit nil
### GetLastHeartbeatAt

`func (o *ExecutionStatus) GetLastHeartbeatAt() int64`

GetLastHeartbeatAt returns the LastHeartbeatAt field if non-nil, zero value otherwise.

### GetLastHeartbeatAtOk

`func (o *ExecutionStatus) GetLastHeartbeatAtOk() (*int64, bool)`

GetLastHeartbeatAtOk returns a tuple with the LastHeartbeatAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastHeartbeatAt

`func (o *ExecutionStatus) SetLastHeartbeatAt(v int64)`

SetLastHeartbeatAt sets LastHeartbeatAt field to given value.

### HasLastHeartbeatAt

`func (o *ExecutionStatus) HasLastHeartbeatAt() bool`

HasLastHeartbeatAt returns a boolean if a field has been set.

### SetLastHeartbeatAtNil

`func (o *ExecutionStatus) SetLastHeartbeatAtNil(b bool)`

 SetLastHeartbeatAtNil sets the value for LastHeartbeatAt to be an explicit nil

### UnsetLastHeartbeatAt
`func (o *ExecutionStatus) UnsetLastHeartbeatAt()`

UnsetLastHeartbeatAt ensures that no value is present for LastHeartbeatAt, not even an explicit nil
### GetOwnerId

`func (o *ExecutionStatus) GetOwnerId() string`

GetOwnerId returns the OwnerId field if non-nil, zero value otherwise.

### GetOwnerIdOk

`func (o *ExecutionStatus) GetOwnerIdOk() (*string, bool)`

GetOwnerIdOk returns a tuple with the OwnerId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOwnerId

`func (o *ExecutionStatus) SetOwnerId(v string)`

SetOwnerId sets OwnerId field to given value.

### HasOwnerId

`func (o *ExecutionStatus) HasOwnerId() bool`

HasOwnerId returns a boolean if a field has been set.

### SetOwnerIdNil

`func (o *ExecutionStatus) SetOwnerIdNil(b bool)`

 SetOwnerIdNil sets the value for OwnerId to be an explicit nil

### UnsetOwnerId
`func (o *ExecutionStatus) UnsetOwnerId()`

UnsetOwnerId ensures that no value is present for OwnerId, not even an explicit nil
### GetExternalMessages

`func (o *ExecutionStatus) GetExternalMessages() ExecutionExternalMessageSummaryDto`

GetExternalMessages returns the ExternalMessages field if non-nil, zero value otherwise.

### GetExternalMessagesOk

`func (o *ExecutionStatus) GetExternalMessagesOk() (*ExecutionExternalMessageSummaryDto, bool)`

GetExternalMessagesOk returns a tuple with the ExternalMessages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExternalMessages

`func (o *ExecutionStatus) SetExternalMessages(v ExecutionExternalMessageSummaryDto)`

SetExternalMessages sets ExternalMessages field to given value.

### HasExternalMessages

`func (o *ExecutionStatus) HasExternalMessages() bool`

HasExternalMessages returns a boolean if a field has been set.

### SetExternalMessagesNil

`func (o *ExecutionStatus) SetExternalMessagesNil(b bool)`

 SetExternalMessagesNil sets the value for ExternalMessages to be an explicit nil

### UnsetExternalMessages
`func (o *ExecutionStatus) UnsetExternalMessages()`

UnsetExternalMessages ensures that no value is present for ExternalMessages, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


