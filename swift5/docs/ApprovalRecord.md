# ApprovalRecord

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
**approvers** | **[String]** |  | [optional] 
**approvalMessage** | **String** |  | [optional] 
**timeout** | **Int64** | Timeout in seconds. | [optional] 
**decidedBy** | **String** |  | [optional] 
**decisionComment** | **String** |  | [optional] 
**createdAt** | **Int64** |  | [optional] 
**decidedAt** | **Int64** |  | [optional] 
**expiresAt** | **Int64** |  | [optional] 
**parentStepPath** | **String** |  | [optional] 
**reviewableGroups** | [ApprovalReviewableGroup] |  | [optional] 
**editedItems** | [String: Array] | Approved item subset keyed by group name. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


