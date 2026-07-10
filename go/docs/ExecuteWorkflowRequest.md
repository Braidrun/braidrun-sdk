# ExecuteWorkflowRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Inputs** | Pointer to **map[string]string** | Input variables for the run, keyed by the workflow&#39;s variable names.  | [optional] 
**EnableMonitoring** | Pointer to **bool** | Whether to record detailed monitoring events for the run. | [optional] [default to true]

## Methods

### NewExecuteWorkflowRequest

`func NewExecuteWorkflowRequest() *ExecuteWorkflowRequest`

NewExecuteWorkflowRequest instantiates a new ExecuteWorkflowRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewExecuteWorkflowRequestWithDefaults

`func NewExecuteWorkflowRequestWithDefaults() *ExecuteWorkflowRequest`

NewExecuteWorkflowRequestWithDefaults instantiates a new ExecuteWorkflowRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetInputs

`func (o *ExecuteWorkflowRequest) GetInputs() map[string]string`

GetInputs returns the Inputs field if non-nil, zero value otherwise.

### GetInputsOk

`func (o *ExecuteWorkflowRequest) GetInputsOk() (*map[string]string, bool)`

GetInputsOk returns a tuple with the Inputs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInputs

`func (o *ExecuteWorkflowRequest) SetInputs(v map[string]string)`

SetInputs sets Inputs field to given value.

### HasInputs

`func (o *ExecuteWorkflowRequest) HasInputs() bool`

HasInputs returns a boolean if a field has been set.

### GetEnableMonitoring

`func (o *ExecuteWorkflowRequest) GetEnableMonitoring() bool`

GetEnableMonitoring returns the EnableMonitoring field if non-nil, zero value otherwise.

### GetEnableMonitoringOk

`func (o *ExecuteWorkflowRequest) GetEnableMonitoringOk() (*bool, bool)`

GetEnableMonitoringOk returns a tuple with the EnableMonitoring field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnableMonitoring

`func (o *ExecuteWorkflowRequest) SetEnableMonitoring(v bool)`

SetEnableMonitoring sets EnableMonitoring field to given value.

### HasEnableMonitoring

`func (o *ExecuteWorkflowRequest) HasEnableMonitoring() bool`

HasEnableMonitoring returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


