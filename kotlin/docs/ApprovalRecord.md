
# ApprovalRecord

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **executionId** | **kotlin.String** |  |  |
| **workflowId** | **kotlin.String** |  |  |
| **stepName** | **kotlin.String** |  |  |
| **ownerId** | **kotlin.String** |  |  |
| **status** | [**ApprovalStatusEnum**](ApprovalStatusEnum.md) |  |  |
| **workflowName** | **kotlin.String** |  |  [optional] |
| **approvers** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **approvalMessage** | **kotlin.String** |  |  [optional] |
| **timeout** | **kotlin.Long** | Timeout in seconds. |  [optional] |
| **decidedBy** | **kotlin.String** |  |  [optional] |
| **decisionComment** | **kotlin.String** |  |  [optional] |
| **createdAt** | **kotlin.Long** |  |  [optional] |
| **decidedAt** | **kotlin.Long** |  |  [optional] |
| **expiresAt** | **kotlin.Long** |  |  [optional] |
| **parentStepPath** | **kotlin.String** |  |  [optional] |
| **reviewableGroups** | [**kotlin.collections.List&lt;ApprovalReviewableGroup&gt;**](ApprovalReviewableGroup.md) |  |  [optional] |
| **editedItems** | **kotlin.collections.Map&lt;kotlin.String, kotlin.collections.List&lt;kotlin.Any&gt;&gt;** | Approved item subset keyed by group name. |  [optional] |



