# WebhookStatsResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**range** | **String** | The reported window key (e.g. &#x60;7d&#x60;). | 
**granularity** | **String** | The bucket size (e.g. &#x60;day&#x60;). | 
**from** | **Int64** |  | 
**to** | **Int64** |  | 
**total** | **Int64** |  | 
**succeeded** | **Int64** |  | 
**failed** | **Int64** |  | 
**successRate** | **Double** |  | 
**failureRate** | **Double** |  | 
**lifetimeTotal** | **Int64** |  | 
**lastTriggeredAt** | **Int64** |  | [optional] 
**avgDurationMs** | **Double** |  | [optional] 
**p95DurationMs** | **Int64** |  | [optional] 
**avgPayloadBytes** | **Double** |  | [optional] 
**peakBucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] 
**points** | [WebhookStatsPoint] |  | 
**failuresByReason** | [WebhookStatsBreakdownItem] |  | [optional] 
**statusCodes** | [WebhookStatsBreakdownItem] |  | [optional] 
**authModes** | [WebhookStatsBreakdownItem] |  | [optional] 
**topClientIps** | [WebhookStatsBreakdownItem] |  | [optional] 
**topUserAgents** | [WebhookStatsBreakdownItem] |  | [optional] 
**recentEvents** | [WebhookStatsRecentEvent] |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


