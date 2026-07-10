# WorkflowListEnvelope

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Workflows** | [**[]WorkflowDto**](WorkflowDto.md) |  | 
**Total** | **int32** |  | 

## Methods

### NewWorkflowListEnvelope

`func NewWorkflowListEnvelope(workflows []WorkflowDto, total int32, ) *WorkflowListEnvelope`

NewWorkflowListEnvelope instantiates a new WorkflowListEnvelope object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWorkflowListEnvelopeWithDefaults

`func NewWorkflowListEnvelopeWithDefaults() *WorkflowListEnvelope`

NewWorkflowListEnvelopeWithDefaults instantiates a new WorkflowListEnvelope object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetWorkflows

`func (o *WorkflowListEnvelope) GetWorkflows() []WorkflowDto`

GetWorkflows returns the Workflows field if non-nil, zero value otherwise.

### GetWorkflowsOk

`func (o *WorkflowListEnvelope) GetWorkflowsOk() (*[]WorkflowDto, bool)`

GetWorkflowsOk returns a tuple with the Workflows field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflows

`func (o *WorkflowListEnvelope) SetWorkflows(v []WorkflowDto)`

SetWorkflows sets Workflows field to given value.


### GetTotal

`func (o *WorkflowListEnvelope) GetTotal() int32`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *WorkflowListEnvelope) GetTotalOk() (*int32, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *WorkflowListEnvelope) SetTotal(v int32)`

SetTotal sets Total field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


