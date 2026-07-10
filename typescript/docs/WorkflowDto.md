
# WorkflowDto

A workflow definition. The top-level, integration-relevant fields are typed here; the deeply-nested authoring structures (`agents`, `workflow` steps, and the various config blocks) are represented as opaque JSON objects because they are internal to the workflow editor and not part of the stable API contract. 

## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`version` | string
`description` | string
`ownerId` | string
`variables` | { [key: string]: string; }
`variableTypes` | { [key: string]: string; }
`variableTags` | { [key: string]: string; }
`agents` | { [key: string]: any; }
`workflow` | Array&lt;{ [key: string]: any; }&gt;
`errorHandling` | { [key: string]: any; }
`timeout` | { [key: string]: any; }
`directoryIsolation` | { [key: string]: any; }
`concurrency` | { [key: string]: any; }
`knowledgeBase` | { [key: string]: any; }
`globalAgent` | { [key: string]: any; }
`codePreamble` | { [key: string]: any; }
`createdAt` | number
`updatedAt` | number
`tags` | Array&lt;string&gt;
`category` | string
`folderPath` | string
`module` | [WorkflowModuleContractDto](WorkflowModuleContractDto.md)
`permissions` | [WorkflowPermissionsDto](WorkflowPermissionsDto.md)
`recovery` | { [key: string]: any; }
`proxy` | { [key: string]: any; }
`marketplaceLink` | { [key: string]: any; }
`sourceTemplateId` | string
`sourceTemplateVersion` | string

## Example

```typescript
import type { WorkflowDto } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "version": null,
  "description": null,
  "ownerId": null,
  "variables": null,
  "variableTypes": null,
  "variableTags": null,
  "agents": null,
  "workflow": null,
  "errorHandling": null,
  "timeout": null,
  "directoryIsolation": null,
  "concurrency": null,
  "knowledgeBase": null,
  "globalAgent": null,
  "codePreamble": null,
  "createdAt": null,
  "updatedAt": null,
  "tags": null,
  "category": null,
  "folderPath": null,
  "module": null,
  "permissions": null,
  "recovery": null,
  "proxy": null,
  "marketplaceLink": null,
  "sourceTemplateId": null,
  "sourceTemplateVersion": null,
} satisfies WorkflowDto

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WorkflowDto
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


