# braidrun_sdk.model.RateLimitError

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**error** | **String** |  | 
**window** | **String** | The rate-limit window (e.g. `1m`). | [optional] 
**limit** | **int** | The request limit for the window. | [optional] 
**retryAfterSeconds** | **int** | Seconds to wait before retrying. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


