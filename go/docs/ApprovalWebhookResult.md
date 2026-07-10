# ApprovalWebhookResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**ApprovalId** | Pointer to **string** |  | [optional] 
**Decision** | Pointer to **string** |  | [optional] 
**Error** | Pointer to **string** |  | [optional] 

## Methods

### NewApprovalWebhookResult

`func NewApprovalWebhookResult(ok bool, ) *ApprovalWebhookResult`

NewApprovalWebhookResult instantiates a new ApprovalWebhookResult object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewApprovalWebhookResultWithDefaults

`func NewApprovalWebhookResultWithDefaults() *ApprovalWebhookResult`

NewApprovalWebhookResultWithDefaults instantiates a new ApprovalWebhookResult object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *ApprovalWebhookResult) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *ApprovalWebhookResult) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *ApprovalWebhookResult) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetApprovalId

`func (o *ApprovalWebhookResult) GetApprovalId() string`

GetApprovalId returns the ApprovalId field if non-nil, zero value otherwise.

### GetApprovalIdOk

`func (o *ApprovalWebhookResult) GetApprovalIdOk() (*string, bool)`

GetApprovalIdOk returns a tuple with the ApprovalId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovalId

`func (o *ApprovalWebhookResult) SetApprovalId(v string)`

SetApprovalId sets ApprovalId field to given value.

### HasApprovalId

`func (o *ApprovalWebhookResult) HasApprovalId() bool`

HasApprovalId returns a boolean if a field has been set.

### GetDecision

`func (o *ApprovalWebhookResult) GetDecision() string`

GetDecision returns the Decision field if non-nil, zero value otherwise.

### GetDecisionOk

`func (o *ApprovalWebhookResult) GetDecisionOk() (*string, bool)`

GetDecisionOk returns a tuple with the Decision field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDecision

`func (o *ApprovalWebhookResult) SetDecision(v string)`

SetDecision sets Decision field to given value.

### HasDecision

`func (o *ApprovalWebhookResult) HasDecision() bool`

HasDecision returns a boolean if a field has been set.

### GetError

`func (o *ApprovalWebhookResult) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *ApprovalWebhookResult) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *ApprovalWebhookResult) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *ApprovalWebhookResult) HasError() bool`

HasError returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


