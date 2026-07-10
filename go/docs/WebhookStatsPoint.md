# WebhookStatsPoint

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**BucketStart** | **int64** |  | 
**BucketEnd** | **int64** |  | 
**Total** | **int64** |  | 
**Succeeded** | **int64** |  | 
**Failed** | **int64** |  | 

## Methods

### NewWebhookStatsPoint

`func NewWebhookStatsPoint(bucketStart int64, bucketEnd int64, total int64, succeeded int64, failed int64, ) *WebhookStatsPoint`

NewWebhookStatsPoint instantiates a new WebhookStatsPoint object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebhookStatsPointWithDefaults

`func NewWebhookStatsPointWithDefaults() *WebhookStatsPoint`

NewWebhookStatsPointWithDefaults instantiates a new WebhookStatsPoint object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetBucketStart

`func (o *WebhookStatsPoint) GetBucketStart() int64`

GetBucketStart returns the BucketStart field if non-nil, zero value otherwise.

### GetBucketStartOk

`func (o *WebhookStatsPoint) GetBucketStartOk() (*int64, bool)`

GetBucketStartOk returns a tuple with the BucketStart field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBucketStart

`func (o *WebhookStatsPoint) SetBucketStart(v int64)`

SetBucketStart sets BucketStart field to given value.


### GetBucketEnd

`func (o *WebhookStatsPoint) GetBucketEnd() int64`

GetBucketEnd returns the BucketEnd field if non-nil, zero value otherwise.

### GetBucketEndOk

`func (o *WebhookStatsPoint) GetBucketEndOk() (*int64, bool)`

GetBucketEndOk returns a tuple with the BucketEnd field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBucketEnd

`func (o *WebhookStatsPoint) SetBucketEnd(v int64)`

SetBucketEnd sets BucketEnd field to given value.


### GetTotal

`func (o *WebhookStatsPoint) GetTotal() int64`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *WebhookStatsPoint) GetTotalOk() (*int64, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *WebhookStatsPoint) SetTotal(v int64)`

SetTotal sets Total field to given value.


### GetSucceeded

`func (o *WebhookStatsPoint) GetSucceeded() int64`

GetSucceeded returns the Succeeded field if non-nil, zero value otherwise.

### GetSucceededOk

`func (o *WebhookStatsPoint) GetSucceededOk() (*int64, bool)`

GetSucceededOk returns a tuple with the Succeeded field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSucceeded

`func (o *WebhookStatsPoint) SetSucceeded(v int64)`

SetSucceeded sets Succeeded field to given value.


### GetFailed

`func (o *WebhookStatsPoint) GetFailed() int64`

GetFailed returns the Failed field if non-nil, zero value otherwise.

### GetFailedOk

`func (o *WebhookStatsPoint) GetFailedOk() (*int64, bool)`

GetFailedOk returns a tuple with the Failed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFailed

`func (o *WebhookStatsPoint) SetFailed(v int64)`

SetFailed sets Failed field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


