# WorkflowPermissionsDto

Per-request permission matrix for the current caller.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**canView** | **boolean** |  | [optional] [default to undefined]
**canExecute** | **boolean** |  | [optional] [default to undefined]
**canEdit** | **boolean** |  | [optional] [default to undefined]
**canShare** | **boolean** |  | [optional] [default to undefined]
**canDelete** | **boolean** |  | [optional] [default to undefined]

## Example

```typescript
import { WorkflowPermissionsDto } from 'braidrun-sdk-axios';

const instance: WorkflowPermissionsDto = {
    canView,
    canExecute,
    canEdit,
    canShare,
    canDelete,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
