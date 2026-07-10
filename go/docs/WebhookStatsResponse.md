# WebhookStatsResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Range** | **string** | The reported window key (e.g. &#x60;7d&#x60;). | 
**Granularity** | **string** | The bucket size (e.g. &#x60;day&#x60;). | 
**From** | **int64** |  | 
**To** | **int64** |  | 
**Total** | **int64** |  | 
**Succeeded** | **int64** |  | 
**Failed** | **int64** |  | 
**SuccessRate** | **float64** |  | 
**FailureRate** | **float64** |  | 
**LifetimeTotal** | **int64** |  | 
**LastTriggeredAt** | Pointer to **NullableInt64** |  | [optional] 
**AvgDurationMs** | Pointer to **NullableFloat64** |  | [optional] 
**P95DurationMs** | Pointer to **NullableInt64** |  | [optional] 
**AvgPayloadBytes** | Pointer to **NullableFloat64** |  | [optional] 
**PeakBucket** | Pointer to [**NullableWebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] 
**Points** | [**[]WebhookStatsPoint**](WebhookStatsPoint.md) |  | 
**FailuresByReason** | Pointer to [**[]WebhookStatsBreakdownItem**](WebhookStatsBreakdownItem.md) |  | [optional] 
**StatusCodes** | Pointer to [**[]WebhookStatsBreakdownItem**](WebhookStatsBreakdownItem.md) |  | [optional] 
**AuthModes** | Pointer to [**[]WebhookStatsBreakdownItem**](WebhookStatsBreakdownItem.md) |  | [optional] 
**TopClientIps** | Pointer to [**[]WebhookStatsBreakdownItem**](WebhookStatsBreakdownItem.md) |  | [optional] 
**TopUserAgents** | Pointer to [**[]WebhookStatsBreakdownItem**](WebhookStatsBreakdownItem.md) |  | [optional] 
**RecentEvents** | Pointer to [**[]WebhookStatsRecentEvent**](WebhookStatsRecentEvent.md) |  | [optional] 

## Methods

### NewWebhookStatsResponse

`func NewWebhookStatsResponse(range_ string, granularity string, from int64, to int64, total int64, succeeded int64, failed int64, successRate float64, failureRate float64, lifetimeTotal int64, points []WebhookStatsPoint, ) *WebhookStatsResponse`

NewWebhookStatsResponse instantiates a new WebhookStatsResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebhookStatsResponseWithDefaults

`func NewWebhookStatsResponseWithDefaults() *WebhookStatsResponse`

NewWebhookStatsResponseWithDefaults instantiates a new WebhookStatsResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRange

`func (o *WebhookStatsResponse) GetRange() string`

GetRange returns the Range field if non-nil, zero value otherwise.

### GetRangeOk

`func (o *WebhookStatsResponse) GetRangeOk() (*string, bool)`

GetRangeOk returns a tuple with the Range field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRange

`func (o *WebhookStatsResponse) SetRange(v string)`

SetRange sets Range field to given value.


### GetGranularity

`func (o *WebhookStatsResponse) GetGranularity() string`

GetGranularity returns the Granularity field if non-nil, zero value otherwise.

### GetGranularityOk

`func (o *WebhookStatsResponse) GetGranularityOk() (*string, bool)`

GetGranularityOk returns a tuple with the Granularity field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGranularity

`func (o *WebhookStatsResponse) SetGranularity(v string)`

SetGranularity sets Granularity field to given value.


### GetFrom

`func (o *WebhookStatsResponse) GetFrom() int64`

GetFrom returns the From field if non-nil, zero value otherwise.

### GetFromOk

`func (o *WebhookStatsResponse) GetFromOk() (*int64, bool)`

GetFromOk returns a tuple with the From field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFrom

`func (o *WebhookStatsResponse) SetFrom(v int64)`

SetFrom sets From field to given value.


### GetTo

`func (o *WebhookStatsResponse) GetTo() int64`

GetTo returns the To field if non-nil, zero value otherwise.

### GetToOk

`func (o *WebhookStatsResponse) GetToOk() (*int64, bool)`

GetToOk returns a tuple with the To field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTo

`func (o *WebhookStatsResponse) SetTo(v int64)`

SetTo sets To field to given value.


### GetTotal

`func (o *WebhookStatsResponse) GetTotal() int64`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *WebhookStatsResponse) GetTotalOk() (*int64, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *WebhookStatsResponse) SetTotal(v int64)`

SetTotal sets Total field to given value.


### GetSucceeded

`func (o *WebhookStatsResponse) GetSucceeded() int64`

GetSucceeded returns the Succeeded field if non-nil, zero value otherwise.

### GetSucceededOk

`func (o *WebhookStatsResponse) GetSucceededOk() (*int64, bool)`

GetSucceededOk returns a tuple with the Succeeded field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSucceeded

`func (o *WebhookStatsResponse) SetSucceeded(v int64)`

SetSucceeded sets Succeeded field to given value.


### GetFailed

`func (o *WebhookStatsResponse) GetFailed() int64`

GetFailed returns the Failed field if non-nil, zero value otherwise.

### GetFailedOk

`func (o *WebhookStatsResponse) GetFailedOk() (*int64, bool)`

GetFailedOk returns a tuple with the Failed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFailed

`func (o *WebhookStatsResponse) SetFailed(v int64)`

SetFailed sets Failed field to given value.


### GetSuccessRate

`func (o *WebhookStatsResponse) GetSuccessRate() float64`

GetSuccessRate returns the SuccessRate field if non-nil, zero value otherwise.

### GetSuccessRateOk

`func (o *WebhookStatsResponse) GetSuccessRateOk() (*float64, bool)`

GetSuccessRateOk returns a tuple with the SuccessRate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSuccessRate

`func (o *WebhookStatsResponse) SetSuccessRate(v float64)`

SetSuccessRate sets SuccessRate field to given value.


### GetFailureRate

`func (o *WebhookStatsResponse) GetFailureRate() float64`

GetFailureRate returns the FailureRate field if non-nil, zero value otherwise.

### GetFailureRateOk

`func (o *WebhookStatsResponse) GetFailureRateOk() (*float64, bool)`

GetFailureRateOk returns a tuple with the FailureRate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFailureRate

`func (o *WebhookStatsResponse) SetFailureRate(v float64)`

SetFailureRate sets FailureRate field to given value.


### GetLifetimeTotal

`func (o *WebhookStatsResponse) GetLifetimeTotal() int64`

GetLifetimeTotal returns the LifetimeTotal field if non-nil, zero value otherwise.

### GetLifetimeTotalOk

`func (o *WebhookStatsResponse) GetLifetimeTotalOk() (*int64, bool)`

GetLifetimeTotalOk returns a tuple with the LifetimeTotal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLifetimeTotal

`func (o *WebhookStatsResponse) SetLifetimeTotal(v int64)`

SetLifetimeTotal sets LifetimeTotal field to given value.


### GetLastTriggeredAt

`func (o *WebhookStatsResponse) GetLastTriggeredAt() int64`

GetLastTriggeredAt returns the LastTriggeredAt field if non-nil, zero value otherwise.

### GetLastTriggeredAtOk

`func (o *WebhookStatsResponse) GetLastTriggeredAtOk() (*int64, bool)`

GetLastTriggeredAtOk returns a tuple with the LastTriggeredAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastTriggeredAt

`func (o *WebhookStatsResponse) SetLastTriggeredAt(v int64)`

SetLastTriggeredAt sets LastTriggeredAt field to given value.

### HasLastTriggeredAt

`func (o *WebhookStatsResponse) HasLastTriggeredAt() bool`

HasLastTriggeredAt returns a boolean if a field has been set.

### SetLastTriggeredAtNil

`func (o *WebhookStatsResponse) SetLastTriggeredAtNil(b bool)`

 SetLastTriggeredAtNil sets the value for LastTriggeredAt to be an explicit nil

### UnsetLastTriggeredAt
`func (o *WebhookStatsResponse) UnsetLastTriggeredAt()`

UnsetLastTriggeredAt ensures that no value is present for LastTriggeredAt, not even an explicit nil
### GetAvgDurationMs

`func (o *WebhookStatsResponse) GetAvgDurationMs() float64`

GetAvgDurationMs returns the AvgDurationMs field if non-nil, zero value otherwise.

### GetAvgDurationMsOk

`func (o *WebhookStatsResponse) GetAvgDurationMsOk() (*float64, bool)`

GetAvgDurationMsOk returns a tuple with the AvgDurationMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvgDurationMs

`func (o *WebhookStatsResponse) SetAvgDurationMs(v float64)`

SetAvgDurationMs sets AvgDurationMs field to given value.

### HasAvgDurationMs

`func (o *WebhookStatsResponse) HasAvgDurationMs() bool`

HasAvgDurationMs returns a boolean if a field has been set.

### SetAvgDurationMsNil

`func (o *WebhookStatsResponse) SetAvgDurationMsNil(b bool)`

 SetAvgDurationMsNil sets the value for AvgDurationMs to be an explicit nil

### UnsetAvgDurationMs
`func (o *WebhookStatsResponse) UnsetAvgDurationMs()`

UnsetAvgDurationMs ensures that no value is present for AvgDurationMs, not even an explicit nil
### GetP95DurationMs

`func (o *WebhookStatsResponse) GetP95DurationMs() int64`

GetP95DurationMs returns the P95DurationMs field if non-nil, zero value otherwise.

### GetP95DurationMsOk

`func (o *WebhookStatsResponse) GetP95DurationMsOk() (*int64, bool)`

GetP95DurationMsOk returns a tuple with the P95DurationMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetP95DurationMs

`func (o *WebhookStatsResponse) SetP95DurationMs(v int64)`

SetP95DurationMs sets P95DurationMs field to given value.

### HasP95DurationMs

`func (o *WebhookStatsResponse) HasP95DurationMs() bool`

HasP95DurationMs returns a boolean if a field has been set.

### SetP95DurationMsNil

`func (o *WebhookStatsResponse) SetP95DurationMsNil(b bool)`

 SetP95DurationMsNil sets the value for P95DurationMs to be an explicit nil

### UnsetP95DurationMs
`func (o *WebhookStatsResponse) UnsetP95DurationMs()`

UnsetP95DurationMs ensures that no value is present for P95DurationMs, not even an explicit nil
### GetAvgPayloadBytes

`func (o *WebhookStatsResponse) GetAvgPayloadBytes() float64`

GetAvgPayloadBytes returns the AvgPayloadBytes field if non-nil, zero value otherwise.

### GetAvgPayloadBytesOk

`func (o *WebhookStatsResponse) GetAvgPayloadBytesOk() (*float64, bool)`

GetAvgPayloadBytesOk returns a tuple with the AvgPayloadBytes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvgPayloadBytes

`func (o *WebhookStatsResponse) SetAvgPayloadBytes(v float64)`

SetAvgPayloadBytes sets AvgPayloadBytes field to given value.

### HasAvgPayloadBytes

`func (o *WebhookStatsResponse) HasAvgPayloadBytes() bool`

HasAvgPayloadBytes returns a boolean if a field has been set.

### SetAvgPayloadBytesNil

`func (o *WebhookStatsResponse) SetAvgPayloadBytesNil(b bool)`

 SetAvgPayloadBytesNil sets the value for AvgPayloadBytes to be an explicit nil

### UnsetAvgPayloadBytes
`func (o *WebhookStatsResponse) UnsetAvgPayloadBytes()`

UnsetAvgPayloadBytes ensures that no value is present for AvgPayloadBytes, not even an explicit nil
### GetPeakBucket

`func (o *WebhookStatsResponse) GetPeakBucket() WebhookStatsPoint`

GetPeakBucket returns the PeakBucket field if non-nil, zero value otherwise.

### GetPeakBucketOk

`func (o *WebhookStatsResponse) GetPeakBucketOk() (*WebhookStatsPoint, bool)`

GetPeakBucketOk returns a tuple with the PeakBucket field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPeakBucket

`func (o *WebhookStatsResponse) SetPeakBucket(v WebhookStatsPoint)`

SetPeakBucket sets PeakBucket field to given value.

### HasPeakBucket

`func (o *WebhookStatsResponse) HasPeakBucket() bool`

HasPeakBucket returns a boolean if a field has been set.

### SetPeakBucketNil

`func (o *WebhookStatsResponse) SetPeakBucketNil(b bool)`

 SetPeakBucketNil sets the value for PeakBucket to be an explicit nil

### UnsetPeakBucket
`func (o *WebhookStatsResponse) UnsetPeakBucket()`

UnsetPeakBucket ensures that no value is present for PeakBucket, not even an explicit nil
### GetPoints

`func (o *WebhookStatsResponse) GetPoints() []WebhookStatsPoint`

GetPoints returns the Points field if non-nil, zero value otherwise.

### GetPointsOk

`func (o *WebhookStatsResponse) GetPointsOk() (*[]WebhookStatsPoint, bool)`

GetPointsOk returns a tuple with the Points field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPoints

`func (o *WebhookStatsResponse) SetPoints(v []WebhookStatsPoint)`

SetPoints sets Points field to given value.


### GetFailuresByReason

`func (o *WebhookStatsResponse) GetFailuresByReason() []WebhookStatsBreakdownItem`

GetFailuresByReason returns the FailuresByReason field if non-nil, zero value otherwise.

### GetFailuresByReasonOk

`func (o *WebhookStatsResponse) GetFailuresByReasonOk() (*[]WebhookStatsBreakdownItem, bool)`

GetFailuresByReasonOk returns a tuple with the FailuresByReason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFailuresByReason

`func (o *WebhookStatsResponse) SetFailuresByReason(v []WebhookStatsBreakdownItem)`

SetFailuresByReason sets FailuresByReason field to given value.

### HasFailuresByReason

`func (o *WebhookStatsResponse) HasFailuresByReason() bool`

HasFailuresByReason returns a boolean if a field has been set.

### GetStatusCodes

`func (o *WebhookStatsResponse) GetStatusCodes() []WebhookStatsBreakdownItem`

GetStatusCodes returns the StatusCodes field if non-nil, zero value otherwise.

### GetStatusCodesOk

`func (o *WebhookStatsResponse) GetStatusCodesOk() (*[]WebhookStatsBreakdownItem, bool)`

GetStatusCodesOk returns a tuple with the StatusCodes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatusCodes

`func (o *WebhookStatsResponse) SetStatusCodes(v []WebhookStatsBreakdownItem)`

SetStatusCodes sets StatusCodes field to given value.

### HasStatusCodes

`func (o *WebhookStatsResponse) HasStatusCodes() bool`

HasStatusCodes returns a boolean if a field has been set.

### GetAuthModes

`func (o *WebhookStatsResponse) GetAuthModes() []WebhookStatsBreakdownItem`

GetAuthModes returns the AuthModes field if non-nil, zero value otherwise.

### GetAuthModesOk

`func (o *WebhookStatsResponse) GetAuthModesOk() (*[]WebhookStatsBreakdownItem, bool)`

GetAuthModesOk returns a tuple with the AuthModes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAuthModes

`func (o *WebhookStatsResponse) SetAuthModes(v []WebhookStatsBreakdownItem)`

SetAuthModes sets AuthModes field to given value.

### HasAuthModes

`func (o *WebhookStatsResponse) HasAuthModes() bool`

HasAuthModes returns a boolean if a field has been set.

### GetTopClientIps

`func (o *WebhookStatsResponse) GetTopClientIps() []WebhookStatsBreakdownItem`

GetTopClientIps returns the TopClientIps field if non-nil, zero value otherwise.

### GetTopClientIpsOk

`func (o *WebhookStatsResponse) GetTopClientIpsOk() (*[]WebhookStatsBreakdownItem, bool)`

GetTopClientIpsOk returns a tuple with the TopClientIps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTopClientIps

`func (o *WebhookStatsResponse) SetTopClientIps(v []WebhookStatsBreakdownItem)`

SetTopClientIps sets TopClientIps field to given value.

### HasTopClientIps

`func (o *WebhookStatsResponse) HasTopClientIps() bool`

HasTopClientIps returns a boolean if a field has been set.

### GetTopUserAgents

`func (o *WebhookStatsResponse) GetTopUserAgents() []WebhookStatsBreakdownItem`

GetTopUserAgents returns the TopUserAgents field if non-nil, zero value otherwise.

### GetTopUserAgentsOk

`func (o *WebhookStatsResponse) GetTopUserAgentsOk() (*[]WebhookStatsBreakdownItem, bool)`

GetTopUserAgentsOk returns a tuple with the TopUserAgents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTopUserAgents

`func (o *WebhookStatsResponse) SetTopUserAgents(v []WebhookStatsBreakdownItem)`

SetTopUserAgents sets TopUserAgents field to given value.

### HasTopUserAgents

`func (o *WebhookStatsResponse) HasTopUserAgents() bool`

HasTopUserAgents returns a boolean if a field has been set.

### GetRecentEvents

`func (o *WebhookStatsResponse) GetRecentEvents() []WebhookStatsRecentEvent`

GetRecentEvents returns the RecentEvents field if non-nil, zero value otherwise.

### GetRecentEventsOk

`func (o *WebhookStatsResponse) GetRecentEventsOk() (*[]WebhookStatsRecentEvent, bool)`

GetRecentEventsOk returns a tuple with the RecentEvents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecentEvents

`func (o *WebhookStatsResponse) SetRecentEvents(v []WebhookStatsRecentEvent)`

SetRecentEvents sets RecentEvents field to given value.

### HasRecentEvents

`func (o *WebhookStatsResponse) HasRecentEvents() bool`

HasRecentEvents returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


