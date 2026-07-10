
# WebhookStatsResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **range** | **kotlin.String** | The reported window key (e.g. &#x60;7d&#x60;). |  |
| **granularity** | **kotlin.String** | The bucket size (e.g. &#x60;day&#x60;). |  |
| **from** | **kotlin.Long** |  |  |
| **to** | **kotlin.Long** |  |  |
| **total** | **kotlin.Long** |  |  |
| **succeeded** | **kotlin.Long** |  |  |
| **failed** | **kotlin.Long** |  |  |
| **successRate** | **kotlin.Double** |  |  |
| **failureRate** | **kotlin.Double** |  |  |
| **lifetimeTotal** | **kotlin.Long** |  |  |
| **points** | [**kotlin.collections.List&lt;WebhookStatsPoint&gt;**](WebhookStatsPoint.md) |  |  |
| **lastTriggeredAt** | **kotlin.Long** |  |  [optional] |
| **avgDurationMs** | **kotlin.Double** |  |  [optional] |
| **p95DurationMs** | **kotlin.Long** |  |  [optional] |
| **avgPayloadBytes** | **kotlin.Double** |  |  [optional] |
| **peakBucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  |  [optional] |
| **failuresByReason** | [**kotlin.collections.List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
| **statusCodes** | [**kotlin.collections.List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
| **authModes** | [**kotlin.collections.List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
| **topClientIps** | [**kotlin.collections.List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
| **topUserAgents** | [**kotlin.collections.List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
| **recentEvents** | [**kotlin.collections.List&lt;WebhookStatsRecentEvent&gt;**](WebhookStatsRecentEvent.md) |  |  [optional] |



