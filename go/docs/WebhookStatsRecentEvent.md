# WebhookStatsRecentEvent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**CreatedAt** | **int64** |  | 
**Outcome** | **string** |  | 
**StatusCode** | Pointer to **NullableInt32** |  | [optional] 
**Message** | Pointer to **NullableString** |  | [optional] 
**FailureReason** | Pointer to **NullableString** |  | [optional] 
**ExecutionId** | Pointer to **NullableString** |  | [optional] 
**DurationMs** | Pointer to **NullableInt64** |  | [optional] 
**PayloadBytes** | Pointer to **NullableInt64** |  | [optional] 
**ClientIp** | Pointer to **NullableString** |  | [optional] 
**UserAgent** | Pointer to **NullableString** |  | [optional] 
**RequestId** | Pointer to **NullableString** |  | [optional] 
**EventType** | Pointer to **NullableString** |  | [optional] 
**AuthMode** | Pointer to **NullableString** |  | [optional] 

## Methods

### NewWebhookStatsRecentEvent

`func NewWebhookStatsRecentEvent(id string, createdAt int64, outcome string, ) *WebhookStatsRecentEvent`

NewWebhookStatsRecentEvent instantiates a new WebhookStatsRecentEvent object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebhookStatsRecentEventWithDefaults

`func NewWebhookStatsRecentEventWithDefaults() *WebhookStatsRecentEvent`

NewWebhookStatsRecentEventWithDefaults instantiates a new WebhookStatsRecentEvent object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *WebhookStatsRecentEvent) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *WebhookStatsRecentEvent) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *WebhookStatsRecentEvent) SetId(v string)`

SetId sets Id field to given value.


### GetCreatedAt

`func (o *WebhookStatsRecentEvent) GetCreatedAt() int64`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *WebhookStatsRecentEvent) GetCreatedAtOk() (*int64, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *WebhookStatsRecentEvent) SetCreatedAt(v int64)`

SetCreatedAt sets CreatedAt field to given value.


### GetOutcome

`func (o *WebhookStatsRecentEvent) GetOutcome() string`

GetOutcome returns the Outcome field if non-nil, zero value otherwise.

### GetOutcomeOk

`func (o *WebhookStatsRecentEvent) GetOutcomeOk() (*string, bool)`

GetOutcomeOk returns a tuple with the Outcome field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOutcome

`func (o *WebhookStatsRecentEvent) SetOutcome(v string)`

SetOutcome sets Outcome field to given value.


### GetStatusCode

`func (o *WebhookStatsRecentEvent) GetStatusCode() int32`

GetStatusCode returns the StatusCode field if non-nil, zero value otherwise.

### GetStatusCodeOk

`func (o *WebhookStatsRecentEvent) GetStatusCodeOk() (*int32, bool)`

GetStatusCodeOk returns a tuple with the StatusCode field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatusCode

`func (o *WebhookStatsRecentEvent) SetStatusCode(v int32)`

SetStatusCode sets StatusCode field to given value.

### HasStatusCode

`func (o *WebhookStatsRecentEvent) HasStatusCode() bool`

HasStatusCode returns a boolean if a field has been set.

### SetStatusCodeNil

`func (o *WebhookStatsRecentEvent) SetStatusCodeNil(b bool)`

 SetStatusCodeNil sets the value for StatusCode to be an explicit nil

### UnsetStatusCode
`func (o *WebhookStatsRecentEvent) UnsetStatusCode()`

UnsetStatusCode ensures that no value is present for StatusCode, not even an explicit nil
### GetMessage

`func (o *WebhookStatsRecentEvent) GetMessage() string`

GetMessage returns the Message field if non-nil, zero value otherwise.

### GetMessageOk

`func (o *WebhookStatsRecentEvent) GetMessageOk() (*string, bool)`

GetMessageOk returns a tuple with the Message field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMessage

`func (o *WebhookStatsRecentEvent) SetMessage(v string)`

SetMessage sets Message field to given value.

### HasMessage

`func (o *WebhookStatsRecentEvent) HasMessage() bool`

HasMessage returns a boolean if a field has been set.

### SetMessageNil

`func (o *WebhookStatsRecentEvent) SetMessageNil(b bool)`

 SetMessageNil sets the value for Message to be an explicit nil

### UnsetMessage
`func (o *WebhookStatsRecentEvent) UnsetMessage()`

UnsetMessage ensures that no value is present for Message, not even an explicit nil
### GetFailureReason

`func (o *WebhookStatsRecentEvent) GetFailureReason() string`

GetFailureReason returns the FailureReason field if non-nil, zero value otherwise.

### GetFailureReasonOk

`func (o *WebhookStatsRecentEvent) GetFailureReasonOk() (*string, bool)`

GetFailureReasonOk returns a tuple with the FailureReason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFailureReason

`func (o *WebhookStatsRecentEvent) SetFailureReason(v string)`

SetFailureReason sets FailureReason field to given value.

### HasFailureReason

`func (o *WebhookStatsRecentEvent) HasFailureReason() bool`

HasFailureReason returns a boolean if a field has been set.

### SetFailureReasonNil

`func (o *WebhookStatsRecentEvent) SetFailureReasonNil(b bool)`

 SetFailureReasonNil sets the value for FailureReason to be an explicit nil

### UnsetFailureReason
`func (o *WebhookStatsRecentEvent) UnsetFailureReason()`

UnsetFailureReason ensures that no value is present for FailureReason, not even an explicit nil
### GetExecutionId

`func (o *WebhookStatsRecentEvent) GetExecutionId() string`

GetExecutionId returns the ExecutionId field if non-nil, zero value otherwise.

### GetExecutionIdOk

`func (o *WebhookStatsRecentEvent) GetExecutionIdOk() (*string, bool)`

GetExecutionIdOk returns a tuple with the ExecutionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExecutionId

`func (o *WebhookStatsRecentEvent) SetExecutionId(v string)`

SetExecutionId sets ExecutionId field to given value.

### HasExecutionId

`func (o *WebhookStatsRecentEvent) HasExecutionId() bool`

HasExecutionId returns a boolean if a field has been set.

### SetExecutionIdNil

`func (o *WebhookStatsRecentEvent) SetExecutionIdNil(b bool)`

 SetExecutionIdNil sets the value for ExecutionId to be an explicit nil

### UnsetExecutionId
`func (o *WebhookStatsRecentEvent) UnsetExecutionId()`

UnsetExecutionId ensures that no value is present for ExecutionId, not even an explicit nil
### GetDurationMs

`func (o *WebhookStatsRecentEvent) GetDurationMs() int64`

GetDurationMs returns the DurationMs field if non-nil, zero value otherwise.

### GetDurationMsOk

`func (o *WebhookStatsRecentEvent) GetDurationMsOk() (*int64, bool)`

GetDurationMsOk returns a tuple with the DurationMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDurationMs

`func (o *WebhookStatsRecentEvent) SetDurationMs(v int64)`

SetDurationMs sets DurationMs field to given value.

### HasDurationMs

`func (o *WebhookStatsRecentEvent) HasDurationMs() bool`

HasDurationMs returns a boolean if a field has been set.

### SetDurationMsNil

`func (o *WebhookStatsRecentEvent) SetDurationMsNil(b bool)`

 SetDurationMsNil sets the value for DurationMs to be an explicit nil

### UnsetDurationMs
`func (o *WebhookStatsRecentEvent) UnsetDurationMs()`

UnsetDurationMs ensures that no value is present for DurationMs, not even an explicit nil
### GetPayloadBytes

`func (o *WebhookStatsRecentEvent) GetPayloadBytes() int64`

GetPayloadBytes returns the PayloadBytes field if non-nil, zero value otherwise.

### GetPayloadBytesOk

`func (o *WebhookStatsRecentEvent) GetPayloadBytesOk() (*int64, bool)`

GetPayloadBytesOk returns a tuple with the PayloadBytes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPayloadBytes

`func (o *WebhookStatsRecentEvent) SetPayloadBytes(v int64)`

SetPayloadBytes sets PayloadBytes field to given value.

### HasPayloadBytes

`func (o *WebhookStatsRecentEvent) HasPayloadBytes() bool`

HasPayloadBytes returns a boolean if a field has been set.

### SetPayloadBytesNil

`func (o *WebhookStatsRecentEvent) SetPayloadBytesNil(b bool)`

 SetPayloadBytesNil sets the value for PayloadBytes to be an explicit nil

### UnsetPayloadBytes
`func (o *WebhookStatsRecentEvent) UnsetPayloadBytes()`

UnsetPayloadBytes ensures that no value is present for PayloadBytes, not even an explicit nil
### GetClientIp

`func (o *WebhookStatsRecentEvent) GetClientIp() string`

GetClientIp returns the ClientIp field if non-nil, zero value otherwise.

### GetClientIpOk

`func (o *WebhookStatsRecentEvent) GetClientIpOk() (*string, bool)`

GetClientIpOk returns a tuple with the ClientIp field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetClientIp

`func (o *WebhookStatsRecentEvent) SetClientIp(v string)`

SetClientIp sets ClientIp field to given value.

### HasClientIp

`func (o *WebhookStatsRecentEvent) HasClientIp() bool`

HasClientIp returns a boolean if a field has been set.

### SetClientIpNil

`func (o *WebhookStatsRecentEvent) SetClientIpNil(b bool)`

 SetClientIpNil sets the value for ClientIp to be an explicit nil

### UnsetClientIp
`func (o *WebhookStatsRecentEvent) UnsetClientIp()`

UnsetClientIp ensures that no value is present for ClientIp, not even an explicit nil
### GetUserAgent

`func (o *WebhookStatsRecentEvent) GetUserAgent() string`

GetUserAgent returns the UserAgent field if non-nil, zero value otherwise.

### GetUserAgentOk

`func (o *WebhookStatsRecentEvent) GetUserAgentOk() (*string, bool)`

GetUserAgentOk returns a tuple with the UserAgent field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUserAgent

`func (o *WebhookStatsRecentEvent) SetUserAgent(v string)`

SetUserAgent sets UserAgent field to given value.

### HasUserAgent

`func (o *WebhookStatsRecentEvent) HasUserAgent() bool`

HasUserAgent returns a boolean if a field has been set.

### SetUserAgentNil

`func (o *WebhookStatsRecentEvent) SetUserAgentNil(b bool)`

 SetUserAgentNil sets the value for UserAgent to be an explicit nil

### UnsetUserAgent
`func (o *WebhookStatsRecentEvent) UnsetUserAgent()`

UnsetUserAgent ensures that no value is present for UserAgent, not even an explicit nil
### GetRequestId

`func (o *WebhookStatsRecentEvent) GetRequestId() string`

GetRequestId returns the RequestId field if non-nil, zero value otherwise.

### GetRequestIdOk

`func (o *WebhookStatsRecentEvent) GetRequestIdOk() (*string, bool)`

GetRequestIdOk returns a tuple with the RequestId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRequestId

`func (o *WebhookStatsRecentEvent) SetRequestId(v string)`

SetRequestId sets RequestId field to given value.

### HasRequestId

`func (o *WebhookStatsRecentEvent) HasRequestId() bool`

HasRequestId returns a boolean if a field has been set.

### SetRequestIdNil

`func (o *WebhookStatsRecentEvent) SetRequestIdNil(b bool)`

 SetRequestIdNil sets the value for RequestId to be an explicit nil

### UnsetRequestId
`func (o *WebhookStatsRecentEvent) UnsetRequestId()`

UnsetRequestId ensures that no value is present for RequestId, not even an explicit nil
### GetEventType

`func (o *WebhookStatsRecentEvent) GetEventType() string`

GetEventType returns the EventType field if non-nil, zero value otherwise.

### GetEventTypeOk

`func (o *WebhookStatsRecentEvent) GetEventTypeOk() (*string, bool)`

GetEventTypeOk returns a tuple with the EventType field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEventType

`func (o *WebhookStatsRecentEvent) SetEventType(v string)`

SetEventType sets EventType field to given value.

### HasEventType

`func (o *WebhookStatsRecentEvent) HasEventType() bool`

HasEventType returns a boolean if a field has been set.

### SetEventTypeNil

`func (o *WebhookStatsRecentEvent) SetEventTypeNil(b bool)`

 SetEventTypeNil sets the value for EventType to be an explicit nil

### UnsetEventType
`func (o *WebhookStatsRecentEvent) UnsetEventType()`

UnsetEventType ensures that no value is present for EventType, not even an explicit nil
### GetAuthMode

`func (o *WebhookStatsRecentEvent) GetAuthMode() string`

GetAuthMode returns the AuthMode field if non-nil, zero value otherwise.

### GetAuthModeOk

`func (o *WebhookStatsRecentEvent) GetAuthModeOk() (*string, bool)`

GetAuthModeOk returns a tuple with the AuthMode field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAuthMode

`func (o *WebhookStatsRecentEvent) SetAuthMode(v string)`

SetAuthMode sets AuthMode field to given value.

### HasAuthMode

`func (o *WebhookStatsRecentEvent) HasAuthMode() bool`

HasAuthMode returns a boolean if a field has been set.

### SetAuthModeNil

`func (o *WebhookStatsRecentEvent) SetAuthModeNil(b bool)`

 SetAuthModeNil sets the value for AuthMode to be an explicit nil

### UnsetAuthMode
`func (o *WebhookStatsRecentEvent) UnsetAuthMode()`

UnsetAuthMode ensures that no value is present for AuthMode, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


