# BraidrunSdk.ApprovalRecord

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
**timeout** | **Number** | Timeout in seconds. | [optional] 
**decidedBy** | **String** |  | [optional] 
**decisionComment** | **String** |  | [optional] 
**createdAt** | **Number** |  | [optional] 
**decidedAt** | **Number** |  | [optional] 
**expiresAt** | **Number** |  | [optional] 
**parentStepPath** | **String** |  | [optional] 
**reviewableGroups** | [**[ApprovalReviewableGroup]**](ApprovalReviewableGroup.md) |  | [optional] 
**editedItems** | **{String: Array}** | Approved item subset keyed by group name. | [optional] 


