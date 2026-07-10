# WebhookStatsResponse

Time-bucketed delivery statistics for a webhook.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**range** | **string** | The reported window key (e.g. &#x60;7d&#x60;). | [default to undefined]
**granularity** | **string** | The bucket size (e.g. &#x60;day&#x60;). | [default to undefined]
**from** | **number** |  | [default to undefined]
**to** | **number** |  | [default to undefined]
**total** | **number** |  | [default to undefined]
**succeeded** | **number** |  | [default to undefined]
**failed** | **number** |  | [default to undefined]
**successRate** | **number** |  | [default to undefined]
**failureRate** | **number** |  | [default to undefined]
**lifetimeTotal** | **number** |  | [default to undefined]
**lastTriggeredAt** | **number** |  | [optional] [default to undefined]
**avgDurationMs** | **number** |  | [optional] [default to undefined]
**p95DurationMs** | **number** |  | [optional] [default to undefined]
**avgPayloadBytes** | **number** |  | [optional] [default to undefined]
**peakBucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] [default to undefined]
**points** | [**Array&lt;WebhookStatsPoint&gt;**](WebhookStatsPoint.md) |  | [default to undefined]
**failuresByReason** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] [default to undefined]
**statusCodes** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] [default to undefined]
**authModes** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] [default to undefined]
**topClientIps** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] [default to undefined]
**topUserAgents** | [**Array&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] [default to undefined]
**recentEvents** | [**Array&lt;WebhookStatsRecentEvent&gt;**](WebhookStatsRecentEvent.md) |  | [optional] [default to undefined]

## Example

```typescript
import { WebhookStatsResponse } from 'braidrun-sdk-axios';

const instance: WebhookStatsResponse = {
    range,
    granularity,
    from,
    to,
    total,
    succeeded,
    failed,
    successRate,
    failureRate,
    lifetimeTotal,
    lastTriggeredAt,
    avgDurationMs,
    p95DurationMs,
    avgPayloadBytes,
    peakBucket,
    points,
    failuresByReason,
    statusCodes,
    authModes,
    topClientIps,
    topUserAgents,
    recentEvents,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
