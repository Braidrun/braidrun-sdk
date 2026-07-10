# WebhookStatsResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**range** | **string** | The reported window key (e.g. &#x60;7d&#x60;). |
**granularity** | **string** | The bucket size (e.g. &#x60;day&#x60;). |
**from** | **int** |  |
**to** | **int** |  |
**total** | **int** |  |
**succeeded** | **int** |  |
**failed** | **int** |  |
**success_rate** | **float** |  |
**failure_rate** | **float** |  |
**lifetime_total** | **int** |  |
**last_triggered_at** | **int** |  | [optional]
**avg_duration_ms** | **float** |  | [optional]
**p95_duration_ms** | **int** |  | [optional]
**avg_payload_bytes** | **float** |  | [optional]
**peak_bucket** | [**\OpenAPI\Client\Model\WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional]
**points** | [**\OpenAPI\Client\Model\WebhookStatsPoint[]**](WebhookStatsPoint.md) |  |
**failures_by_reason** | [**\OpenAPI\Client\Model\WebhookStatsBreakdownItem[]**](WebhookStatsBreakdownItem.md) |  | [optional]
**status_codes** | [**\OpenAPI\Client\Model\WebhookStatsBreakdownItem[]**](WebhookStatsBreakdownItem.md) |  | [optional]
**auth_modes** | [**\OpenAPI\Client\Model\WebhookStatsBreakdownItem[]**](WebhookStatsBreakdownItem.md) |  | [optional]
**top_client_ips** | [**\OpenAPI\Client\Model\WebhookStatsBreakdownItem[]**](WebhookStatsBreakdownItem.md) |  | [optional]
**top_user_agents** | [**\OpenAPI\Client\Model\WebhookStatsBreakdownItem[]**](WebhookStatsBreakdownItem.md) |  | [optional]
**recent_events** | [**\OpenAPI\Client\Model\WebhookStatsRecentEvent[]**](WebhookStatsRecentEvent.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
