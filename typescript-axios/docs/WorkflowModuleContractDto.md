# WorkflowModuleContractDto

Declares a workflow as a reusable module with a typed input/output contract. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**enabled** | **boolean** |  | [optional] [default to undefined]
**displayName** | **string** |  | [optional] [default to undefined]
**description** | **string** |  | [optional] [default to undefined]
**category** | **string** |  | [optional] [default to undefined]
**icon** | **string** |  | [optional] [default to undefined]
**tags** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**inputs** | [**Array&lt;ModuleInputSpecDto&gt;**](ModuleInputSpecDto.md) |  | [optional] [default to undefined]
**outputs** | [**Array&lt;ModuleOutputSpecDto&gt;**](ModuleOutputSpecDto.md) |  | [optional] [default to undefined]
**contractVersion** | **string** |  | [optional] [default to undefined]
**deprecated** | **boolean** |  | [optional] [default to undefined]
**deprecationNote** | **string** |  | [optional] [default to undefined]
**examples** | [**Array&lt;ModuleUsageExampleDto&gt;**](ModuleUsageExampleDto.md) |  | [optional] [default to undefined]

## Example

```typescript
import { WorkflowModuleContractDto } from 'braidrun-sdk-axios';

const instance: WorkflowModuleContractDto = {
    enabled,
    displayName,
    description,
    category,
    icon,
    tags,
    inputs,
    outputs,
    contractVersion,
    deprecated,
    deprecationNote,
    examples,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
