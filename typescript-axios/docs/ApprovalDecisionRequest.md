# ApprovalDecisionRequest

Optional payload attached to an approve/reject decision.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**comment** | **string** |  | [optional] [default to undefined]
**editedItems** | **{ [key: string]: Array&lt;any&gt;; }** | Approved item subset keyed by group name. When omitted the engine uses the original items unchanged.  | [optional] [default to undefined]

## Example

```typescript
import { ApprovalDecisionRequest } from 'braidrun-sdk-axios';

const instance: ApprovalDecisionRequest = {
    comment,
    editedItems,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
