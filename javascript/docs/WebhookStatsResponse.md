# BraidrunSdk.WebhookStatsResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**range** | **String** | The reported window key (e.g. &#x60;7d&#x60;). | 
**granularity** | **String** | The bucket size (e.g. &#x60;day&#x60;). | 
**from** | **Number** |  | 
**to** | **Number** |  | 
**total** | **Number** |  | 
**succeeded** | **Number** |  | 
**failed** | **Number** |  | 
**successRate** | **Number** |  | 
**failureRate** | **Number** |  | 
**lifetimeTotal** | **Number** |  | 
**lastTriggeredAt** | **Number** |  | [optional] 
**avgDurationMs** | **Number** |  | [optional] 
**p95DurationMs** | **Number** |  | [optional] 
**avgPayloadBytes** | **Number** |  | [optional] 
**peakBucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] 
**points** | [**[WebhookStatsPoint]**](WebhookStatsPoint.md) |  | 
**failuresByReason** | [**[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**statusCodes** | [**[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**authModes** | [**[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**topClientIps** | [**[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**topUserAgents** | [**[WebhookStatsBreakdownItem]**](WebhookStatsBreakdownItem.md) |  | [optional] 
**recentEvents** | [**[WebhookStatsRecentEvent]**](WebhookStatsRecentEvent.md) |  | [optional] 


