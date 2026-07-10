# braidrun_sdk.model.ApprovalReviewableGroup

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**sourceVar** | **String** |  | 
**outputVar** | **String** |  | 
**title** | **String** |  | [optional] 
**keyField** | **String** |  | [optional] 
**columns** | [**List<ReviewableActionColumnDto>**](ReviewableActionColumnDto.md) |  | [optional] [default to const []]
**items** | **List<Object>** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional] 
**itemsCount** | **int** | Row count; preserved even when `items` is stripped. | [optional] 
**sourcePath** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


