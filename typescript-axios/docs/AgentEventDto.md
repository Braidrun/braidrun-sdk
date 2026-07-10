# AgentEventDto

A single monitoring event emitted during a step.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**timestamp** | **number** |  | [default to undefined]
**type** | **string** |  | [default to undefined]
**category** | **string** |  | [default to undefined]
**subCategory** | **string** |  | [optional] [default to undefined]
**summary** | **string** |  | [default to undefined]
**detail** | **string** |  | [optional] [default to undefined]
**inputTokens** | **number** |  | [optional] [default to undefined]
**outputTokens** | **number** |  | [optional] [default to undefined]
**totalTokens** | **number** |  | [optional] [default to undefined]

## Example

```typescript
import { AgentEventDto } from 'braidrun-sdk-axios';

const instance: AgentEventDto = {
    timestamp,
    type,
    category,
    subCategory,
    summary,
    detail,
    inputTokens,
    outputTokens,
    totalTokens,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
