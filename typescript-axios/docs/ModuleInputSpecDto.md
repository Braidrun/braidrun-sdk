# ModuleInputSpecDto


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  | [default to undefined]
**type** | **string** |  | [optional] [default to 'string']
**required** | **boolean** |  | [optional] [default to undefined]
**_default** | **string** |  | [optional] [default to undefined]
**description** | **string** |  | [optional] [default to undefined]
**example** | **string** |  | [optional] [default to undefined]
**mapsToVariable** | **string** |  | [optional] [default to undefined]
**allowedValues** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**min** | **number** |  | [optional] [default to undefined]
**max** | **number** |  | [optional] [default to undefined]

## Example

```typescript
import { ModuleInputSpecDto } from 'braidrun-sdk-axios';

const instance: ModuleInputSpecDto = {
    name,
    type,
    required,
    _default,
    description,
    example,
    mapsToVariable,
    allowedValues,
    min,
    max,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
