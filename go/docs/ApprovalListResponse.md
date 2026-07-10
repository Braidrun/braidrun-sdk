# ApprovalListResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Approvals** | [**[]ApprovalRecord**](ApprovalRecord.md) |  | 
**Total** | **int32** |  | 
**Page** | Pointer to **NullableInt32** |  | [optional] 
**Size** | Pointer to **NullableInt32** |  | [optional] 

## Methods

### NewApprovalListResponse

`func NewApprovalListResponse(approvals []ApprovalRecord, total int32, ) *ApprovalListResponse`

NewApprovalListResponse instantiates a new ApprovalListResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewApprovalListResponseWithDefaults

`func NewApprovalListResponseWithDefaults() *ApprovalListResponse`

NewApprovalListResponseWithDefaults instantiates a new ApprovalListResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetApprovals

`func (o *ApprovalListResponse) GetApprovals() []ApprovalRecord`

GetApprovals returns the Approvals field if non-nil, zero value otherwise.

### GetApprovalsOk

`func (o *ApprovalListResponse) GetApprovalsOk() (*[]ApprovalRecord, bool)`

GetApprovalsOk returns a tuple with the Approvals field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovals

`func (o *ApprovalListResponse) SetApprovals(v []ApprovalRecord)`

SetApprovals sets Approvals field to given value.


### GetTotal

`func (o *ApprovalListResponse) GetTotal() int32`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *ApprovalListResponse) GetTotalOk() (*int32, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *ApprovalListResponse) SetTotal(v int32)`

SetTotal sets Total field to given value.


### GetPage

`func (o *ApprovalListResponse) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *ApprovalListResponse) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *ApprovalListResponse) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *ApprovalListResponse) HasPage() bool`

HasPage returns a boolean if a field has been set.

### SetPageNil

`func (o *ApprovalListResponse) SetPageNil(b bool)`

 SetPageNil sets the value for Page to be an explicit nil

### UnsetPage
`func (o *ApprovalListResponse) UnsetPage()`

UnsetPage ensures that no value is present for Page, not even an explicit nil
### GetSize

`func (o *ApprovalListResponse) GetSize() int32`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *ApprovalListResponse) GetSizeOk() (*int32, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *ApprovalListResponse) SetSize(v int32)`

SetSize sets Size field to given value.

### HasSize

`func (o *ApprovalListResponse) HasSize() bool`

HasSize returns a boolean if a field has been set.

### SetSizeNil

`func (o *ApprovalListResponse) SetSizeNil(b bool)`

 SetSizeNil sets the value for Size to be an explicit nil

### UnsetSize
`func (o *ApprovalListResponse) UnsetSize()`

UnsetSize ensures that no value is present for Size, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


