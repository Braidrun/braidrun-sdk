# ExecuteWorkflowRequest

Body for starting a workflow execution via the Open Platform API.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**inputs** | **{ [key: string]: string; }** | Input variables for the run, keyed by the workflow\&#39;s variable names.  | [optional] [default to undefined]
**enableMonitoring** | **boolean** | Whether to record detailed monitoring events for the run. | [optional] [default to true]

## Example

```typescript
import { ExecuteWorkflowRequest } from 'braidrun-sdk-axios';

const instance: ExecuteWorkflowRequest = {
    inputs,
    enableMonitoring,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
