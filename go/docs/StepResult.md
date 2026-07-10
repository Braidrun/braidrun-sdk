# StepResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**StepName** | **string** |  | 
**Status** | **string** |  | 
**Output** | Pointer to **NullableString** |  | [optional] 
**Error** | Pointer to **NullableString** |  | [optional] 
**StartedAt** | **int64** |  | 
**CompletedAt** | Pointer to **NullableInt64** |  | [optional] 
**Duration** | Pointer to **NullableInt64** |  | [optional] 
**AgentName** | Pointer to **NullableString** |  | [optional] 
**Retries** | Pointer to **int32** |  | [optional] 
**Events** | Pointer to [**[]AgentEventDto**](AgentEventDto.md) |  | [optional] 
**StepType** | Pointer to **string** |  | [optional] [default to "normal"]
**Artifacts** | Pointer to [**[]ArtifactDto**](ArtifactDto.md) |  | [optional] 
**GroupChatMessages** | Pointer to **[]map[string]interface{}** | Group-chat messages emitted by the step (opaque structure). | [optional] 
**IterationInfo** | Pointer to **map[string]interface{}** | repeat_until iteration info (opaque structure). | [optional] 
**DelegationRecords** | Pointer to **[]map[string]interface{}** | agent_based delegation records (opaque structure). | [optional] 
**ParentStepName** | Pointer to **NullableString** |  | [optional] 
**SubWorkflowName** | Pointer to **NullableString** |  | [optional] 
**ProducedVariables** | Pointer to **map[string]string** | A map of string keys to string values. | [optional] 

## Methods

### NewStepResult

`func NewStepResult(stepName string, status string, startedAt int64, ) *StepResult`

NewStepResult instantiates a new StepResult object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewStepResultWithDefaults

`func NewStepResultWithDefaults() *StepResult`

NewStepResultWithDefaults instantiates a new StepResult object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetStepName

`func (o *StepResult) GetStepName() string`

GetStepName returns the StepName field if non-nil, zero value otherwise.

### GetStepNameOk

`func (o *StepResult) GetStepNameOk() (*string, bool)`

GetStepNameOk returns a tuple with the StepName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStepName

`func (o *StepResult) SetStepName(v string)`

SetStepName sets StepName field to given value.


### GetStatus

`func (o *StepResult) GetStatus() string`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *StepResult) GetStatusOk() (*string, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *StepResult) SetStatus(v string)`

SetStatus sets Status field to given value.


### GetOutput

`func (o *StepResult) GetOutput() string`

GetOutput returns the Output field if non-nil, zero value otherwise.

### GetOutputOk

`func (o *StepResult) GetOutputOk() (*string, bool)`

GetOutputOk returns a tuple with the Output field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOutput

`func (o *StepResult) SetOutput(v string)`

SetOutput sets Output field to given value.

### HasOutput

`func (o *StepResult) HasOutput() bool`

HasOutput returns a boolean if a field has been set.

### SetOutputNil

`func (o *StepResult) SetOutputNil(b bool)`

 SetOutputNil sets the value for Output to be an explicit nil

### UnsetOutput
`func (o *StepResult) UnsetOutput()`

UnsetOutput ensures that no value is present for Output, not even an explicit nil
### GetError

`func (o *StepResult) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *StepResult) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *StepResult) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *StepResult) HasError() bool`

HasError returns a boolean if a field has been set.

### SetErrorNil

`func (o *StepResult) SetErrorNil(b bool)`

 SetErrorNil sets the value for Error to be an explicit nil

### UnsetError
`func (o *StepResult) UnsetError()`

UnsetError ensures that no value is present for Error, not even an explicit nil
### GetStartedAt

`func (o *StepResult) GetStartedAt() int64`

GetStartedAt returns the StartedAt field if non-nil, zero value otherwise.

### GetStartedAtOk

`func (o *StepResult) GetStartedAtOk() (*int64, bool)`

GetStartedAtOk returns a tuple with the StartedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStartedAt

`func (o *StepResult) SetStartedAt(v int64)`

SetStartedAt sets StartedAt field to given value.


### GetCompletedAt

`func (o *StepResult) GetCompletedAt() int64`

GetCompletedAt returns the CompletedAt field if non-nil, zero value otherwise.

### GetCompletedAtOk

`func (o *StepResult) GetCompletedAtOk() (*int64, bool)`

GetCompletedAtOk returns a tuple with the CompletedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCompletedAt

`func (o *StepResult) SetCompletedAt(v int64)`

SetCompletedAt sets CompletedAt field to given value.

### HasCompletedAt

`func (o *StepResult) HasCompletedAt() bool`

HasCompletedAt returns a boolean if a field has been set.

### SetCompletedAtNil

`func (o *StepResult) SetCompletedAtNil(b bool)`

 SetCompletedAtNil sets the value for CompletedAt to be an explicit nil

### UnsetCompletedAt
`func (o *StepResult) UnsetCompletedAt()`

UnsetCompletedAt ensures that no value is present for CompletedAt, not even an explicit nil
### GetDuration

`func (o *StepResult) GetDuration() int64`

GetDuration returns the Duration field if non-nil, zero value otherwise.

### GetDurationOk

`func (o *StepResult) GetDurationOk() (*int64, bool)`

GetDurationOk returns a tuple with the Duration field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDuration

`func (o *StepResult) SetDuration(v int64)`

SetDuration sets Duration field to given value.

### HasDuration

`func (o *StepResult) HasDuration() bool`

HasDuration returns a boolean if a field has been set.

### SetDurationNil

`func (o *StepResult) SetDurationNil(b bool)`

 SetDurationNil sets the value for Duration to be an explicit nil

### UnsetDuration
`func (o *StepResult) UnsetDuration()`

UnsetDuration ensures that no value is present for Duration, not even an explicit nil
### GetAgentName

`func (o *StepResult) GetAgentName() string`

GetAgentName returns the AgentName field if non-nil, zero value otherwise.

### GetAgentNameOk

`func (o *StepResult) GetAgentNameOk() (*string, bool)`

GetAgentNameOk returns a tuple with the AgentName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentName

`func (o *StepResult) SetAgentName(v string)`

SetAgentName sets AgentName field to given value.

### HasAgentName

`func (o *StepResult) HasAgentName() bool`

HasAgentName returns a boolean if a field has been set.

### SetAgentNameNil

`func (o *StepResult) SetAgentNameNil(b bool)`

 SetAgentNameNil sets the value for AgentName to be an explicit nil

### UnsetAgentName
`func (o *StepResult) UnsetAgentName()`

UnsetAgentName ensures that no value is present for AgentName, not even an explicit nil
### GetRetries

`func (o *StepResult) GetRetries() int32`

GetRetries returns the Retries field if non-nil, zero value otherwise.

### GetRetriesOk

`func (o *StepResult) GetRetriesOk() (*int32, bool)`

GetRetriesOk returns a tuple with the Retries field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRetries

`func (o *StepResult) SetRetries(v int32)`

SetRetries sets Retries field to given value.

### HasRetries

`func (o *StepResult) HasRetries() bool`

HasRetries returns a boolean if a field has been set.

### GetEvents

`func (o *StepResult) GetEvents() []AgentEventDto`

GetEvents returns the Events field if non-nil, zero value otherwise.

### GetEventsOk

`func (o *StepResult) GetEventsOk() (*[]AgentEventDto, bool)`

GetEventsOk returns a tuple with the Events field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEvents

`func (o *StepResult) SetEvents(v []AgentEventDto)`

SetEvents sets Events field to given value.

### HasEvents

`func (o *StepResult) HasEvents() bool`

HasEvents returns a boolean if a field has been set.

### GetStepType

`func (o *StepResult) GetStepType() string`

GetStepType returns the StepType field if non-nil, zero value otherwise.

### GetStepTypeOk

`func (o *StepResult) GetStepTypeOk() (*string, bool)`

GetStepTypeOk returns a tuple with the StepType field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStepType

`func (o *StepResult) SetStepType(v string)`

SetStepType sets StepType field to given value.

### HasStepType

`func (o *StepResult) HasStepType() bool`

HasStepType returns a boolean if a field has been set.

### GetArtifacts

`func (o *StepResult) GetArtifacts() []ArtifactDto`

GetArtifacts returns the Artifacts field if non-nil, zero value otherwise.

### GetArtifactsOk

`func (o *StepResult) GetArtifactsOk() (*[]ArtifactDto, bool)`

GetArtifactsOk returns a tuple with the Artifacts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetArtifacts

`func (o *StepResult) SetArtifacts(v []ArtifactDto)`

SetArtifacts sets Artifacts field to given value.

### HasArtifacts

`func (o *StepResult) HasArtifacts() bool`

HasArtifacts returns a boolean if a field has been set.

### GetGroupChatMessages

`func (o *StepResult) GetGroupChatMessages() []map[string]interface{}`

GetGroupChatMessages returns the GroupChatMessages field if non-nil, zero value otherwise.

### GetGroupChatMessagesOk

`func (o *StepResult) GetGroupChatMessagesOk() (*[]map[string]interface{}, bool)`

GetGroupChatMessagesOk returns a tuple with the GroupChatMessages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroupChatMessages

`func (o *StepResult) SetGroupChatMessages(v []map[string]interface{})`

SetGroupChatMessages sets GroupChatMessages field to given value.

### HasGroupChatMessages

`func (o *StepResult) HasGroupChatMessages() bool`

HasGroupChatMessages returns a boolean if a field has been set.

### SetGroupChatMessagesNil

`func (o *StepResult) SetGroupChatMessagesNil(b bool)`

 SetGroupChatMessagesNil sets the value for GroupChatMessages to be an explicit nil

### UnsetGroupChatMessages
`func (o *StepResult) UnsetGroupChatMessages()`

UnsetGroupChatMessages ensures that no value is present for GroupChatMessages, not even an explicit nil
### GetIterationInfo

`func (o *StepResult) GetIterationInfo() map[string]interface{}`

GetIterationInfo returns the IterationInfo field if non-nil, zero value otherwise.

### GetIterationInfoOk

`func (o *StepResult) GetIterationInfoOk() (*map[string]interface{}, bool)`

GetIterationInfoOk returns a tuple with the IterationInfo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIterationInfo

`func (o *StepResult) SetIterationInfo(v map[string]interface{})`

SetIterationInfo sets IterationInfo field to given value.

### HasIterationInfo

`func (o *StepResult) HasIterationInfo() bool`

HasIterationInfo returns a boolean if a field has been set.

### SetIterationInfoNil

`func (o *StepResult) SetIterationInfoNil(b bool)`

 SetIterationInfoNil sets the value for IterationInfo to be an explicit nil

### UnsetIterationInfo
`func (o *StepResult) UnsetIterationInfo()`

UnsetIterationInfo ensures that no value is present for IterationInfo, not even an explicit nil
### GetDelegationRecords

`func (o *StepResult) GetDelegationRecords() []map[string]interface{}`

GetDelegationRecords returns the DelegationRecords field if non-nil, zero value otherwise.

### GetDelegationRecordsOk

`func (o *StepResult) GetDelegationRecordsOk() (*[]map[string]interface{}, bool)`

GetDelegationRecordsOk returns a tuple with the DelegationRecords field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDelegationRecords

`func (o *StepResult) SetDelegationRecords(v []map[string]interface{})`

SetDelegationRecords sets DelegationRecords field to given value.

### HasDelegationRecords

`func (o *StepResult) HasDelegationRecords() bool`

HasDelegationRecords returns a boolean if a field has been set.

### SetDelegationRecordsNil

`func (o *StepResult) SetDelegationRecordsNil(b bool)`

 SetDelegationRecordsNil sets the value for DelegationRecords to be an explicit nil

### UnsetDelegationRecords
`func (o *StepResult) UnsetDelegationRecords()`

UnsetDelegationRecords ensures that no value is present for DelegationRecords, not even an explicit nil
### GetParentStepName

`func (o *StepResult) GetParentStepName() string`

GetParentStepName returns the ParentStepName field if non-nil, zero value otherwise.

### GetParentStepNameOk

`func (o *StepResult) GetParentStepNameOk() (*string, bool)`

GetParentStepNameOk returns a tuple with the ParentStepName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetParentStepName

`func (o *StepResult) SetParentStepName(v string)`

SetParentStepName sets ParentStepName field to given value.

### HasParentStepName

`func (o *StepResult) HasParentStepName() bool`

HasParentStepName returns a boolean if a field has been set.

### SetParentStepNameNil

`func (o *StepResult) SetParentStepNameNil(b bool)`

 SetParentStepNameNil sets the value for ParentStepName to be an explicit nil

### UnsetParentStepName
`func (o *StepResult) UnsetParentStepName()`

UnsetParentStepName ensures that no value is present for ParentStepName, not even an explicit nil
### GetSubWorkflowName

`func (o *StepResult) GetSubWorkflowName() string`

GetSubWorkflowName returns the SubWorkflowName field if non-nil, zero value otherwise.

### GetSubWorkflowNameOk

`func (o *StepResult) GetSubWorkflowNameOk() (*string, bool)`

GetSubWorkflowNameOk returns a tuple with the SubWorkflowName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSubWorkflowName

`func (o *StepResult) SetSubWorkflowName(v string)`

SetSubWorkflowName sets SubWorkflowName field to given value.

### HasSubWorkflowName

`func (o *StepResult) HasSubWorkflowName() bool`

HasSubWorkflowName returns a boolean if a field has been set.

### SetSubWorkflowNameNil

`func (o *StepResult) SetSubWorkflowNameNil(b bool)`

 SetSubWorkflowNameNil sets the value for SubWorkflowName to be an explicit nil

### UnsetSubWorkflowName
`func (o *StepResult) UnsetSubWorkflowName()`

UnsetSubWorkflowName ensures that no value is present for SubWorkflowName, not even an explicit nil
### GetProducedVariables

`func (o *StepResult) GetProducedVariables() map[string]string`

GetProducedVariables returns the ProducedVariables field if non-nil, zero value otherwise.

### GetProducedVariablesOk

`func (o *StepResult) GetProducedVariablesOk() (*map[string]string, bool)`

GetProducedVariablesOk returns a tuple with the ProducedVariables field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProducedVariables

`func (o *StepResult) SetProducedVariables(v map[string]string)`

SetProducedVariables sets ProducedVariables field to given value.

### HasProducedVariables

`func (o *StepResult) HasProducedVariables() bool`

HasProducedVariables returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


