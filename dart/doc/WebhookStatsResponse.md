# braidrun_sdk.model.WebhookStatsResponse

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**range** | **String** | The reported window key (e.g. `7d`). | 
**granularity** | **String** | The bucket size (e.g. `day`). | 
**from** | **int** |  | 
**to** | **int** |  | 
**total** | **int** |  | 
**succeeded** | **int** |  | 
**failed** | **int** |  | 
**successRate** | **double** |  | 
**failureRate** | **double** |  | 
**lifetimeTotal** | **int** |  | 
**lastTriggeredAt** | **int** |  | [optional] 
**avgDurationMs** | **double** |  | [optional] 
**p95DurationMs** | **int** |  | [optional] 
**avgPayloadBytes** | **double** |  | [optional] 
**peakBucket** | [**WebhookStatsPoint**](WebhookStatsPoint.md) |  | [optional] 
**points** | [**List<WebhookStatsPoint>**](WebhookStatsPoint.md) |  | [default to const []]
**failuresByReason** | [**List<WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md) |  | [optional] [default to const []]
**statusCodes** | [**List<WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md) |  | [optional] [default to const []]
**authModes** | [**List<WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md) |  | [optional] [default to const []]
**topClientIps** | [**List<WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md) |  | [optional] [default to const []]
**topUserAgents** | [**List<WebhookStatsBreakdownItem>**](WebhookStatsBreakdownItem.md) |  | [optional] [default to const []]
**recentEvents** | [**List<WebhookStatsRecentEvent>**](WebhookStatsRecentEvent.md) |  | [optional] [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


