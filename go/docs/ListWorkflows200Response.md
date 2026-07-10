# ListWorkflows200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Workflows** | [**[]WorkflowDto**](WorkflowDto.md) |  | 
**Total** | **int32** |  | 
**Items** | [**[]WorkflowDto**](WorkflowDto.md) |  | 
**Page** | **int32** |  | 
**Size** | **int32** |  | 

## Methods

### NewListWorkflows200Response

`func NewListWorkflows200Response(workflows []WorkflowDto, total int32, items []WorkflowDto, page int32, size int32, ) *ListWorkflows200Response`

NewListWorkflows200Response instantiates a new ListWorkflows200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewListWorkflows200ResponseWithDefaults

`func NewListWorkflows200ResponseWithDefaults() *ListWorkflows200Response`

NewListWorkflows200ResponseWithDefaults instantiates a new ListWorkflows200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetWorkflows

`func (o *ListWorkflows200Response) GetWorkflows() []WorkflowDto`

GetWorkflows returns the Workflows field if non-nil, zero value otherwise.

### GetWorkflowsOk

`func (o *ListWorkflows200Response) GetWorkflowsOk() (*[]WorkflowDto, bool)`

GetWorkflowsOk returns a tuple with the Workflows field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflows

`func (o *ListWorkflows200Response) SetWorkflows(v []WorkflowDto)`

SetWorkflows sets Workflows field to given value.


### GetTotal

`func (o *ListWorkflows200Response) GetTotal() int32`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *ListWorkflows200Response) GetTotalOk() (*int32, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *ListWorkflows200Response) SetTotal(v int32)`

SetTotal sets Total field to given value.


### GetItems

`func (o *ListWorkflows200Response) GetItems() []WorkflowDto`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *ListWorkflows200Response) GetItemsOk() (*[]WorkflowDto, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *ListWorkflows200Response) SetItems(v []WorkflowDto)`

SetItems sets Items field to given value.


### GetPage

`func (o *ListWorkflows200Response) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *ListWorkflows200Response) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *ListWorkflows200Response) SetPage(v int32)`

SetPage sets Page field to given value.


### GetSize

`func (o *ListWorkflows200Response) GetSize() int32`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *ListWorkflows200Response) GetSizeOk() (*int32, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *ListWorkflows200Response) SetSize(v int32)`

SetSize sets Size field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


