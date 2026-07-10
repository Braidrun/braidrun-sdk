# WorkflowListEnvelope

Un-paginated workflow list (returned when no page/size is sent).

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**workflows** | [**Array&lt;WorkflowDto&gt;**](WorkflowDto.md) |  | [default to undefined]
**total** | **number** |  | [default to undefined]

## Example

```typescript
import { WorkflowListEnvelope } from 'braidrun-sdk-axios';

const instance: WorkflowListEnvelope = {
    workflows,
    total,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
