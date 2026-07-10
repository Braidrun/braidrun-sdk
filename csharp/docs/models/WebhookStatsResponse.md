# Braidrun.Sdk.Model.WebhookStatsResponse
Time-bucketed delivery statistics for a webhook.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Range** | **string** | The reported window key (e.g. &#x60;7d&#x60;). | 
**Granularity** | **string** | The bucket size (e.g. &#x60;day&#x60;). | 
**From** | **long** |  | 
**To** | **long** |  | 
**Total** | **long** |  | 
**Succeeded** | **long** |  | 
**Failed** | **long** |  | 
**SuccessRate** | **double** |  | 
**FailureRate** | **double** |  | 
**LifetimeTotal** | **long** |  | 
**Points** | [**List&lt;WebhookStatsPoint&gt;**](WebhookStatsPoint.md) |  | 
**LastTriggeredAt** | **long** |  | [optional] 
**AvgDurationMs** | **double** |  | [optional] 
**P95DurationMs** | **long** |  | [optional] 
**AvgPayloadBytes** | **double** |  | [optional] 
**PeakBucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] 
**FailuresByReason** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] 
**StatusCodes** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] 
**AuthModes** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] 
**TopClientIps** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] 
**TopUserAgents** | [**List&lt;WebhookStatsBreakdownItem&gt;**](WebhookStatsBreakdownItem.md) |  | [optional] 
**RecentEvents** | [**List&lt;WebhookStatsRecentEvent&gt;**](WebhookStatsRecentEvent.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

