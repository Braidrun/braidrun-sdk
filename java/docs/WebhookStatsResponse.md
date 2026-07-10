

# WebhookStatsResponse

Time-bucketed delivery statistics for a webhook.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**range** | **String** | The reported window key (e.g. &#x60;7d&#x60;). |  |
|**granularity** | **String** | The bucket size (e.g. &#x60;day&#x60;). |  |
|**from** | **Long** |  |  |
|**to** | **Long** |  |  |
|**total** | **Long** |  |  |
|**succeeded** | **Long** |  |  |
|**failed** | **Long** |  |  |
|**successRate** | **Double** |  |  |
|**failureRate** | **Double** |  |  |
|**lifetimeTotal** | **Long** |  |  |
|**lastTriggeredAt** | **Long** |  |  [optional] |
|**avgDurationMs** | **Double** |  |  [optional] |
|**p95DurationMs** | **Long** |  |  [optional] |
|**avgPayloadBytes** | **Double** |  |  [optional] |
|**peakBucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  |  [optional] |
|**points** | [**List&lt;WebhookStatsPoint&gt;**](WebhookStatsPoint.md) |  |  |
|**failuresByReason** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
|**statusCodes** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
|**authModes** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
|**topClientIps** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
|**topUserAgents** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  |  [optional] |
|**recentEvents** | [**List&lt;WebhookStatsRecentEvent&gt;**](WebhookStatsRecentEvent.md) |  |  [optional] |



