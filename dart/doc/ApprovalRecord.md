# braidrun_sdk.model.ApprovalRecord

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**executionId** | **String** |  | 
**workflowId** | **String** |  | 
**workflowName** | **String** |  | [optional] 
**stepName** | **String** |  | 
**ownerId** | **String** |  | 
**status** | [**ApprovalStatusEnum**](ApprovalStatusEnum.md) |  | 
**approvers** | **List<String>** |  | [optional] [default to const []]
**approvalMessage** | **String** |  | [optional] 
**timeout** | **int** | Timeout in seconds. | [optional] 
**decidedBy** | **String** |  | [optional] 
**decisionComment** | **String** |  | [optional] 
**createdAt** | **int** |  | [optional] 
**decidedAt** | **int** |  | [optional] 
**expiresAt** | **int** |  | [optional] 
**parentStepPath** | **String** |  | [optional] 
**reviewableGroups** | [**List<ApprovalReviewableGroup>**](ApprovalReviewableGroup.md) |  | [optional] [default to const []]
**editedItems** | [**Map<String, List<Object>>**](List.md) | Approved item subset keyed by group name. | [optional] [default to const {}]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


