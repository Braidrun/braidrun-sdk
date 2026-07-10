# PaginatedWorkflows

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Items** | [**[]WorkflowDto**](WorkflowDto.md) |  | 
**Total** | **int32** |  | 
**Page** | **int32** |  | 
**Size** | **int32** |  | 

## Methods

### NewPaginatedWorkflows

`func NewPaginatedWorkflows(items []WorkflowDto, total int32, page int32, size int32, ) *PaginatedWorkflows`

NewPaginatedWorkflows instantiates a new PaginatedWorkflows object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewPaginatedWorkflowsWithDefaults

`func NewPaginatedWorkflowsWithDefaults() *PaginatedWorkflows`

NewPaginatedWorkflowsWithDefaults instantiates a new PaginatedWorkflows object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetItems

`func (o *PaginatedWorkflows) GetItems() []WorkflowDto`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *PaginatedWorkflows) GetItemsOk() (*[]WorkflowDto, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *PaginatedWorkflows) SetItems(v []WorkflowDto)`

SetItems sets Items field to given value.


### GetTotal

`func (o *PaginatedWorkflows) GetTotal() int32`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *PaginatedWorkflows) GetTotalOk() (*int32, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *PaginatedWorkflows) SetTotal(v int32)`

SetTotal sets Total field to given value.


### GetPage

`func (o *PaginatedWorkflows) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *PaginatedWorkflows) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *PaginatedWorkflows) SetPage(v int32)`

SetPage sets Page field to given value.


### GetSize

`func (o *PaginatedWorkflows) GetSize() int32`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *PaginatedWorkflows) GetSizeOk() (*int32, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *PaginatedWorkflows) SetSize(v int32)`

SetSize sets Size field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


