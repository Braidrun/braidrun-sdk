# ApprovalRecord

A manual approval raised by an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [default to undefined]
**executionId** | **string** |  | [default to undefined]
**workflowId** | **string** |  | [default to undefined]
**workflowName** | **string** |  | [optional] [default to undefined]
**stepName** | **string** |  | [default to undefined]
**ownerId** | **string** |  | [default to undefined]
**status** | [**ApprovalStatusEnum**](ApprovalStatusEnum.md) |  | [default to undefined]
**approvers** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**approvalMessage** | **string** |  | [optional] [default to undefined]
**timeout** | **number** | Timeout in seconds. | [optional] [default to undefined]
**decidedBy** | **string** |  | [optional] [default to undefined]
**decisionComment** | **string** |  | [optional] [default to undefined]
**createdAt** | **number** |  | [optional] [default to undefined]
**decidedAt** | **number** |  | [optional] [default to undefined]
**expiresAt** | **number** |  | [optional] [default to undefined]
**parentStepPath** | **string** |  | [optional] [default to undefined]
**reviewableGroups** | [**Array&lt;ApprovalReviewableGroup&gt;**](ApprovalReviewableGroup.md) |  | [optional] [default to undefined]
**editedItems** | **{ [key: string]: Array&lt;any&gt;; }** | Approved item subset keyed by group name. | [optional] [default to undefined]

## Example

```typescript
import { ApprovalRecord } from 'braidrun-sdk-axios';

const instance: ApprovalRecord = {
    id,
    executionId,
    workflowId,
    workflowName,
    stepName,
    ownerId,
    status,
    approvers,
    approvalMessage,
    timeout,
    decidedBy,
    decisionComment,
    createdAt,
    decidedAt,
    expiresAt,
    parentStepPath,
    reviewableGroups,
    editedItems,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
