# ModelRegionRestrictedError

Returned when a workflow uses a model that is not permitted in the caller\'s region. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**error** | **string** |  | [default to undefined]
**code** | **string** |  | [default to undefined]
**countryCode** | **string** | The ISO country code that triggered the restriction. | [optional] [default to undefined]
**policy** | **string** | The policy that disallows the model. | [optional] [default to undefined]
**sourceUrl** | **string** | Reference URL for the policy. | [optional] [default to undefined]

## Example

```typescript
import { ModelRegionRestrictedError } from 'braidrun-sdk-axios';

const instance: ModelRegionRestrictedError = {
    error,
    code,
    countryCode,
    policy,
    sourceUrl,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
