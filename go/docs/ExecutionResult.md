# ExecutionResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ExecutionId** | **string** |  | 
**Status** | [**ExecutionStatusEnum**](ExecutionStatusEnum.md) |  | 
**WorkflowId** | **string** |  | 
**StepResults** | Pointer to [**map[string]StepResult**](StepResult.md) |  | [optional] 
**StartedAt** | **int64** |  | 
**CompletedAt** | Pointer to **NullableInt64** |  | [optional] 
**Duration** | Pointer to **NullableInt64** | Total run duration in milliseconds. | [optional] 
**Error** | Pointer to **NullableString** |  | [optional] 
**RecoveredFailureSteps** | Pointer to **[]string** |  | [optional] 
**DebugState** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 

## Methods

### NewExecutionResult

`func NewExecutionResult(executionId string, status ExecutionStatusEnum, workflowId string, startedAt int64, ) *ExecutionResult`

NewExecutionResult instantiates a new ExecutionResult object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewExecutionResultWithDefaults

`func NewExecutionResultWithDefaults() *ExecutionResult`

NewExecutionResultWithDefaults instantiates a new ExecutionResult object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetExecutionId

`func (o *ExecutionResult) GetExecutionId() string`

GetExecutionId returns the ExecutionId field if non-nil, zero value otherwise.

### GetExecutionIdOk

`func (o *ExecutionResult) GetExecutionIdOk() (*string, bool)`

GetExecutionIdOk returns a tuple with the ExecutionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExecutionId

`func (o *ExecutionResult) SetExecutionId(v string)`

SetExecutionId sets ExecutionId field to given value.


### GetStatus

`func (o *ExecutionResult) GetStatus() ExecutionStatusEnum`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *ExecutionResult) GetStatusOk() (*ExecutionStatusEnum, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *ExecutionResult) SetStatus(v ExecutionStatusEnum)`

SetStatus sets Status field to given value.


### GetWorkflowId

`func (o *ExecutionResult) GetWorkflowId() string`

GetWorkflowId returns the WorkflowId field if non-nil, zero value otherwise.

### GetWorkflowIdOk

`func (o *ExecutionResult) GetWorkflowIdOk() (*string, bool)`

GetWorkflowIdOk returns a tuple with the WorkflowId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflowId

`func (o *ExecutionResult) SetWorkflowId(v string)`

SetWorkflowId sets WorkflowId field to given value.


### GetStepResults

`func (o *ExecutionResult) GetStepResults() map[string]StepResult`

GetStepResults returns the StepResults field if non-nil, zero value otherwise.

### GetStepResultsOk

`func (o *ExecutionResult) GetStepResultsOk() (*map[string]StepResult, bool)`

GetStepResultsOk returns a tuple with the StepResults field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStepResults

`func (o *ExecutionResult) SetStepResults(v map[string]StepResult)`

SetStepResults sets StepResults field to given value.

### HasStepResults

`func (o *ExecutionResult) HasStepResults() bool`

HasStepResults returns a boolean if a field has been set.

### GetStartedAt

`func (o *ExecutionResult) GetStartedAt() int64`

GetStartedAt returns the StartedAt field if non-nil, zero value otherwise.

### GetStartedAtOk

`func (o *ExecutionResult) GetStartedAtOk() (*int64, bool)`

GetStartedAtOk returns a tuple with the StartedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStartedAt

`func (o *ExecutionResult) SetStartedAt(v int64)`

SetStartedAt sets StartedAt field to given value.


### GetCompletedAt

`func (o *ExecutionResult) GetCompletedAt() int64`

GetCompletedAt returns the CompletedAt field if non-nil, zero value otherwise.

### GetCompletedAtOk

`func (o *ExecutionResult) GetCompletedAtOk() (*int64, bool)`

GetCompletedAtOk returns a tuple with the CompletedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCompletedAt

`func (o *ExecutionResult) SetCompletedAt(v int64)`

SetCompletedAt sets CompletedAt field to given value.

### HasCompletedAt

`func (o *ExecutionResult) HasCompletedAt() bool`

HasCompletedAt returns a boolean if a field has been set.

### SetCompletedAtNil

`func (o *ExecutionResult) SetCompletedAtNil(b bool)`

 SetCompletedAtNil sets the value for CompletedAt to be an explicit nil

### UnsetCompletedAt
`func (o *ExecutionResult) UnsetCompletedAt()`

UnsetCompletedAt ensures that no value is present for CompletedAt, not even an explicit nil
### GetDuration

`func (o *ExecutionResult) GetDuration() int64`

GetDuration returns the Duration field if non-nil, zero value otherwise.

### GetDurationOk

`func (o *ExecutionResult) GetDurationOk() (*int64, bool)`

GetDurationOk returns a tuple with the Duration field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDuration

`func (o *ExecutionResult) SetDuration(v int64)`

SetDuration sets Duration field to given value.

### HasDuration

`func (o *ExecutionResult) HasDuration() bool`

HasDuration returns a boolean if a field has been set.

### SetDurationNil

`func (o *ExecutionResult) SetDurationNil(b bool)`

 SetDurationNil sets the value for Duration to be an explicit nil

### UnsetDuration
`func (o *ExecutionResult) UnsetDuration()`

UnsetDuration ensures that no value is present for Duration, not even an explicit nil
### GetError

`func (o *ExecutionResult) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *ExecutionResult) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *ExecutionResult) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *ExecutionResult) HasError() bool`

HasError returns a boolean if a field has been set.

### SetErrorNil

`func (o *ExecutionResult) SetErrorNil(b bool)`

 SetErrorNil sets the value for Error to be an explicit nil

### UnsetError
`func (o *ExecutionResult) UnsetError()`

UnsetError ensures that no value is present for Error, not even an explicit nil
### GetRecoveredFailureSteps

`func (o *ExecutionResult) GetRecoveredFailureSteps() []string`

GetRecoveredFailureSteps returns the RecoveredFailureSteps field if non-nil, zero value otherwise.

### GetRecoveredFailureStepsOk

`func (o *ExecutionResult) GetRecoveredFailureStepsOk() (*[]string, bool)`

GetRecoveredFailureStepsOk returns a tuple with the RecoveredFailureSteps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecoveredFailureSteps

`func (o *ExecutionResult) SetRecoveredFailureSteps(v []string)`

SetRecoveredFailureSteps sets RecoveredFailureSteps field to given value.

### HasRecoveredFailureSteps

`func (o *ExecutionResult) HasRecoveredFailureSteps() bool`

HasRecoveredFailureSteps returns a boolean if a field has been set.

### GetDebugState

`func (o *ExecutionResult) GetDebugState() map[string]interface{}`

GetDebugState returns the DebugState field if non-nil, zero value otherwise.

### GetDebugStateOk

`func (o *ExecutionResult) GetDebugStateOk() (*map[string]interface{}, bool)`

GetDebugStateOk returns a tuple with the DebugState field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDebugState

`func (o *ExecutionResult) SetDebugState(v map[string]interface{})`

SetDebugState sets DebugState field to given value.

### HasDebugState

`func (o *ExecutionResult) HasDebugState() bool`

HasDebugState returns a boolean if a field has been set.

### SetDebugStateNil

`func (o *ExecutionResult) SetDebugStateNil(b bool)`

 SetDebugStateNil sets the value for DebugState to be an explicit nil

### UnsetDebugState
`func (o *ExecutionResult) UnsetDebugState()`

UnsetDebugState ensures that no value is present for DebugState, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


