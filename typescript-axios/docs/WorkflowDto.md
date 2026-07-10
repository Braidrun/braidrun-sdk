# WorkflowDto

A workflow definition. The top-level, integration-relevant fields are typed here; the deeply-nested authoring structures (`agents`, `workflow` steps, and the various config blocks) are represented as opaque JSON objects because they are internal to the workflow editor and not part of the stable API contract. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**version** | **string** |  | [default to undefined]
**description** | **string** |  | [default to undefined]
**ownerId** | **string** |  | [optional] [default to undefined]
**variables** | **{ [key: string]: string; }** | A map of string keys to string values. | [optional] [default to undefined]
**variable_types** | **{ [key: string]: string; }** | A map of string keys to string values. | [optional] [default to undefined]
**variable_tags** | **{ [key: string]: string; }** | A map of string keys to string values. | [optional] [default to undefined]
**agents** | **{ [key: string]: any; }** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] [default to undefined]
**workflow** | **Array&lt;{ [key: string]: any; }&gt;** | Ordered workflow steps (opaque authoring structure). | [optional] [default to undefined]
**errorHandling** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**timeout** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**directoryIsolation** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**concurrency** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**knowledgeBase** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**globalAgent** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**codePreamble** | **{ [key: string]: any; }** | Per-language code preamble config (opaque authoring structure). | [optional] [default to undefined]
**createdAt** | **number** | Creation time (epoch ms). | [optional] [default to undefined]
**updatedAt** | **number** | Last update time (epoch ms). | [optional] [default to undefined]
**tags** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**category** | **string** |  | [optional] [default to undefined]
**folderPath** | **string** | UI folder path. Empty/null means root. | [optional] [default to undefined]
**module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] [default to undefined]
**permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] [default to undefined]
**recovery** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**proxy** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**marketplaceLink** | **{ [key: string]: any; }** | An arbitrary JSON object. | [optional] [default to undefined]
**sourceTemplateId** | **string** |  | [optional] [default to undefined]
**sourceTemplateVersion** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { WorkflowDto } from 'braidrun-sdk-axios';

const instance: WorkflowDto = {
    id,
    name,
    version,
    description,
    ownerId,
    variables,
    variable_types,
    variable_tags,
    agents,
    workflow,
    errorHandling,
    timeout,
    directoryIsolation,
    concurrency,
    knowledgeBase,
    globalAgent,
    codePreamble,
    createdAt,
    updatedAt,
    tags,
    category,
    folderPath,
    module,
    permissions,
    recovery,
    proxy,
    marketplaceLink,
    sourceTemplateId,
    sourceTemplateVersion,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
