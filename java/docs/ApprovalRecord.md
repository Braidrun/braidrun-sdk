

# ApprovalRecord

A manual approval raised by an execution.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**executionId** | **String** |  |  |
|**workflowId** | **String** |  |  |
|**workflowName** | **String** |  |  [optional] |
|**stepName** | **String** |  |  |
|**ownerId** | **String** |  |  |
|**status** | **ApprovalStatusEnum** |  |  |
|**approvers** | **List&lt;String&gt;** |  |  [optional] |
|**approvalMessage** | **String** |  |  [optional] |
|**timeout** | **Long** | Timeout in seconds. |  [optional] |
|**decidedBy** | **String** |  |  [optional] |
|**decisionComment** | **String** |  |  [optional] |
|**createdAt** | **Long** |  |  [optional] |
|**decidedAt** | **Long** |  |  [optional] |
|**expiresAt** | **Long** |  |  [optional] |
|**parentStepPath** | **String** |  |  [optional] |
|**reviewableGroups** | [**List&lt;ApprovalReviewableGroup&gt;**](ApprovalReviewableGroup.md) |  |  [optional] |
|**editedItems** | **Map&lt;String, List&lt;Object&gt;&gt;** | Approved item subset keyed by group name. |  [optional] |



