# RateLimitError


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**error** | **string** |  | [default to undefined]
**window** | **string** | The rate-limit window (e.g. &#x60;1m&#x60;). | [optional] [default to undefined]
**limit** | **number** | The request limit for the window. | [optional] [default to undefined]
**retryAfterSeconds** | **number** | Seconds to wait before retrying. | [optional] [default to undefined]

## Example

```typescript
import { RateLimitError } from 'braidrun-sdk-axios';

const instance: RateLimitError = {
    error,
    window,
    limit,
    retryAfterSeconds,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
