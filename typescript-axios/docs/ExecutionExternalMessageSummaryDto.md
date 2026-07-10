# ExecutionExternalMessageSummaryDto

Summary of outbound third-party chat messages during a run.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**count** | **number** |  | [optional] [default to undefined]
**services** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**latestService** | **string** |  | [optional] [default to undefined]
**latestDirection** | **string** |  | [optional] [default to undefined]
**latestContent** | **string** |  | [optional] [default to undefined]
**latestAt** | **number** |  | [optional] [default to undefined]
**latestStepName** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { ExecutionExternalMessageSummaryDto } from 'braidrun-sdk-axios';

const instance: ExecutionExternalMessageSummaryDto = {
    count,
    services,
    latestService,
    latestDirection,
    latestContent,
    latestAt,
    latestStepName,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
