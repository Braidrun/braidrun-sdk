# Braidrun.Sdk.Model.ApprovalRecord
A manual approval raised by an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**ExecutionId** | **string** |  | 
**WorkflowId** | **string** |  | 
**StepName** | **string** |  | 
**OwnerId** | **string** |  | 
**Status** | **ApprovalStatusEnum** |  | 
**WorkflowName** | **string** |  | [optional] 
**Approvers** | **List&lt;string&gt;** |  | [optional] 
**ApprovalMessage** | **string** |  | [optional] 
**Timeout** | **long** | Timeout in seconds. | [optional] 
**DecidedBy** | **string** |  | [optional] 
**DecisionComment** | **string** |  | [optional] 
**CreatedAt** | **long** |  | [optional] 
**DecidedAt** | **long** |  | [optional] 
**ExpiresAt** | **long** |  | [optional] 
**ParentStepPath** | **string** |  | [optional] 
**ReviewableGroups** | [**List&lt;ApprovalReviewableGroup&gt;**](ApprovalReviewableGroup.md) |  | [optional] 
**EditedItems** | **Dictionary&lt;string, List&lt;Object&gt;&gt;** | Approved item subset keyed by group name. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

