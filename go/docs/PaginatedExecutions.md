# PaginatedExecutions

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Items** | [**[]ExecutionStatus**](ExecutionStatus.md) |  | 
**Total** | **int32** |  | 
**Page** | **int32** |  | 
**Size** | **int32** |  | 

## Methods

### NewPaginatedExecutions

`func NewPaginatedExecutions(items []ExecutionStatus, total int32, page int32, size int32, ) *PaginatedExecutions`

NewPaginatedExecutions instantiates a new PaginatedExecutions object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewPaginatedExecutionsWithDefaults

`func NewPaginatedExecutionsWithDefaults() *PaginatedExecutions`

NewPaginatedExecutionsWithDefaults instantiates a new PaginatedExecutions object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetItems

`func (o *PaginatedExecutions) GetItems() []ExecutionStatus`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *PaginatedExecutions) GetItemsOk() (*[]ExecutionStatus, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *PaginatedExecutions) SetItems(v []ExecutionStatus)`

SetItems sets Items field to given value.


### GetTotal

`func (o *PaginatedExecutions) GetTotal() int32`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *PaginatedExecutions) GetTotalOk() (*int32, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *PaginatedExecutions) SetTotal(v int32)`

SetTotal sets Total field to given value.


### GetPage

`func (o *PaginatedExecutions) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *PaginatedExecutions) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *PaginatedExecutions) SetPage(v int32)`

SetPage sets Page field to given value.


### GetSize

`func (o *PaginatedExecutions) GetSize() int32`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *PaginatedExecutions) GetSizeOk() (*int32, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *PaginatedExecutions) SetSize(v int32)`

SetSize sets Size field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


