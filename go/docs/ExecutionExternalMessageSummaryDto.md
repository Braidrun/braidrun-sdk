# ExecutionExternalMessageSummaryDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Count** | Pointer to **int32** |  | [optional] 
**Services** | Pointer to **[]string** |  | [optional] 
**LatestService** | Pointer to **NullableString** |  | [optional] 
**LatestDirection** | Pointer to **NullableString** |  | [optional] 
**LatestContent** | Pointer to **NullableString** |  | [optional] 
**LatestAt** | Pointer to **NullableInt64** |  | [optional] 
**LatestStepName** | Pointer to **NullableString** |  | [optional] 

## Methods

### NewExecutionExternalMessageSummaryDto

`func NewExecutionExternalMessageSummaryDto() *ExecutionExternalMessageSummaryDto`

NewExecutionExternalMessageSummaryDto instantiates a new ExecutionExternalMessageSummaryDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewExecutionExternalMessageSummaryDtoWithDefaults

`func NewExecutionExternalMessageSummaryDtoWithDefaults() *ExecutionExternalMessageSummaryDto`

NewExecutionExternalMessageSummaryDtoWithDefaults instantiates a new ExecutionExternalMessageSummaryDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetCount

`func (o *ExecutionExternalMessageSummaryDto) GetCount() int32`

GetCount returns the Count field if non-nil, zero value otherwise.

### GetCountOk

`func (o *ExecutionExternalMessageSummaryDto) GetCountOk() (*int32, bool)`

GetCountOk returns a tuple with the Count field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCount

`func (o *ExecutionExternalMessageSummaryDto) SetCount(v int32)`

SetCount sets Count field to given value.

### HasCount

`func (o *ExecutionExternalMessageSummaryDto) HasCount() bool`

HasCount returns a boolean if a field has been set.

### GetServices

`func (o *ExecutionExternalMessageSummaryDto) GetServices() []string`

GetServices returns the Services field if non-nil, zero value otherwise.

### GetServicesOk

`func (o *ExecutionExternalMessageSummaryDto) GetServicesOk() (*[]string, bool)`

GetServicesOk returns a tuple with the Services field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetServices

`func (o *ExecutionExternalMessageSummaryDto) SetServices(v []string)`

SetServices sets Services field to given value.

### HasServices

`func (o *ExecutionExternalMessageSummaryDto) HasServices() bool`

HasServices returns a boolean if a field has been set.

### GetLatestService

`func (o *ExecutionExternalMessageSummaryDto) GetLatestService() string`

GetLatestService returns the LatestService field if non-nil, zero value otherwise.

### GetLatestServiceOk

`func (o *ExecutionExternalMessageSummaryDto) GetLatestServiceOk() (*string, bool)`

GetLatestServiceOk returns a tuple with the LatestService field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLatestService

`func (o *ExecutionExternalMessageSummaryDto) SetLatestService(v string)`

SetLatestService sets LatestService field to given value.

### HasLatestService

`func (o *ExecutionExternalMessageSummaryDto) HasLatestService() bool`

HasLatestService returns a boolean if a field has been set.

### SetLatestServiceNil

`func (o *ExecutionExternalMessageSummaryDto) SetLatestServiceNil(b bool)`

 SetLatestServiceNil sets the value for LatestService to be an explicit nil

### UnsetLatestService
`func (o *ExecutionExternalMessageSummaryDto) UnsetLatestService()`

UnsetLatestService ensures that no value is present for LatestService, not even an explicit nil
### GetLatestDirection

`func (o *ExecutionExternalMessageSummaryDto) GetLatestDirection() string`

GetLatestDirection returns the LatestDirection field if non-nil, zero value otherwise.

### GetLatestDirectionOk

`func (o *ExecutionExternalMessageSummaryDto) GetLatestDirectionOk() (*string, bool)`

GetLatestDirectionOk returns a tuple with the LatestDirection field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLatestDirection

`func (o *ExecutionExternalMessageSummaryDto) SetLatestDirection(v string)`

SetLatestDirection sets LatestDirection field to given value.

### HasLatestDirection

`func (o *ExecutionExternalMessageSummaryDto) HasLatestDirection() bool`

HasLatestDirection returns a boolean if a field has been set.

### SetLatestDirectionNil

`func (o *ExecutionExternalMessageSummaryDto) SetLatestDirectionNil(b bool)`

 SetLatestDirectionNil sets the value for LatestDirection to be an explicit nil

### UnsetLatestDirection
`func (o *ExecutionExternalMessageSummaryDto) UnsetLatestDirection()`

UnsetLatestDirection ensures that no value is present for LatestDirection, not even an explicit nil
### GetLatestContent

`func (o *ExecutionExternalMessageSummaryDto) GetLatestContent() string`

GetLatestContent returns the LatestContent field if non-nil, zero value otherwise.

### GetLatestContentOk

`func (o *ExecutionExternalMessageSummaryDto) GetLatestContentOk() (*string, bool)`

GetLatestContentOk returns a tuple with the LatestContent field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLatestContent

`func (o *ExecutionExternalMessageSummaryDto) SetLatestContent(v string)`

SetLatestContent sets LatestContent field to given value.

### HasLatestContent

`func (o *ExecutionExternalMessageSummaryDto) HasLatestContent() bool`

HasLatestContent returns a boolean if a field has been set.

### SetLatestContentNil

`func (o *ExecutionExternalMessageSummaryDto) SetLatestContentNil(b bool)`

 SetLatestContentNil sets the value for LatestContent to be an explicit nil

### UnsetLatestContent
`func (o *ExecutionExternalMessageSummaryDto) UnsetLatestContent()`

UnsetLatestContent ensures that no value is present for LatestContent, not even an explicit nil
### GetLatestAt

`func (o *ExecutionExternalMessageSummaryDto) GetLatestAt() int64`

GetLatestAt returns the LatestAt field if non-nil, zero value otherwise.

### GetLatestAtOk

`func (o *ExecutionExternalMessageSummaryDto) GetLatestAtOk() (*int64, bool)`

GetLatestAtOk returns a tuple with the LatestAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLatestAt

`func (o *ExecutionExternalMessageSummaryDto) SetLatestAt(v int64)`

SetLatestAt sets LatestAt field to given value.

### HasLatestAt

`func (o *ExecutionExternalMessageSummaryDto) HasLatestAt() bool`

HasLatestAt returns a boolean if a field has been set.

### SetLatestAtNil

`func (o *ExecutionExternalMessageSummaryDto) SetLatestAtNil(b bool)`

 SetLatestAtNil sets the value for LatestAt to be an explicit nil

### UnsetLatestAt
`func (o *ExecutionExternalMessageSummaryDto) UnsetLatestAt()`

UnsetLatestAt ensures that no value is present for LatestAt, not even an explicit nil
### GetLatestStepName

`func (o *ExecutionExternalMessageSummaryDto) GetLatestStepName() string`

GetLatestStepName returns the LatestStepName field if non-nil, zero value otherwise.

### GetLatestStepNameOk

`func (o *ExecutionExternalMessageSummaryDto) GetLatestStepNameOk() (*string, bool)`

GetLatestStepNameOk returns a tuple with the LatestStepName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLatestStepName

`func (o *ExecutionExternalMessageSummaryDto) SetLatestStepName(v string)`

SetLatestStepName sets LatestStepName field to given value.

### HasLatestStepName

`func (o *ExecutionExternalMessageSummaryDto) HasLatestStepName() bool`

HasLatestStepName returns a boolean if a field has been set.

### SetLatestStepNameNil

`func (o *ExecutionExternalMessageSummaryDto) SetLatestStepNameNil(b bool)`

 SetLatestStepNameNil sets the value for LatestStepName to be an explicit nil

### UnsetLatestStepName
`func (o *ExecutionExternalMessageSummaryDto) UnsetLatestStepName()`

UnsetLatestStepName ensures that no value is present for LatestStepName, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


