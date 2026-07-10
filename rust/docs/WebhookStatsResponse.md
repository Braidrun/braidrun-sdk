# WebhookStatsResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**range** | **String** | The reported window key (e.g. `7d`). | 
**granularity** | **String** | The bucket size (e.g. `day`). | 
**from** | **i64** |  | 
**to** | **i64** |  | 
**total** | **i64** |  | 
**succeeded** | **i64** |  | 
**failed** | **i64** |  | 
**success_rate** | **f64** |  | 
**failure_rate** | **f64** |  | 
**lifetime_total** | **i64** |  | 
**last_triggered_at** | Option<**i64**> |  | [optional]
**avg_duration_ms** | Option<**f64**> |  | [optional]
**p95_duration_ms** | Option<**i64**> |  | [optional]
**avg_payload_bytes** | Option<**f64**> |  | [optional]
**peak_bucket** | Option<[**models::WebhookStatsPoint**](WebhookStatsPoint.md)> |  | [optional]
**points** | [**Vec<models::WebhookStatsPoint>**](WebhookStatsPoint.md) |  | 
**failures_by_reason** | Option<[**Vec<models::WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md)> |  | [optional]
**status_codes** | Option<[**Vec<models::WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md)> |  | [optional]
**auth_modes** | Option<[**Vec<models::WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md)> |  | [optional]
**top_client_ips** | Option<[**Vec<models::WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md)> |  | [optional]
**top_user_agents** | Option<[**Vec<models::WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md)> |  | [optional]
**recent_events** | Option<[**Vec<models::WebhookStatsRecentEvent>**](WebhookStatsRecentEvent.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


