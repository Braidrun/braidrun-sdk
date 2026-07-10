# Braidrun.Sdk.Model.WorkflowDto
A workflow definition. The top-level, integration-relevant fields are typed here; the deeply-nested authoring structures (`agents`, `workflow` steps, and the various config blocks) are represented as opaque JSON objects because they are internal to the workflow editor and not part of the stable API contract. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Name** | **string** |  | 
**VarVersion** | **string** |  | 
**Description** | **string** |  | 
**OwnerId** | **string** |  | [optional] 
**Variables** | **Dictionary&lt;string, string&gt;** | A map of string keys to string values. | [optional] 
**VariableTypes** | **Dictionary&lt;string, string&gt;** | A map of string keys to string values. | [optional] 
**VariableTags** | **Dictionary&lt;string, string&gt;** | A map of string keys to string values. | [optional] 
**Agents** | **Dictionary&lt;string, Object&gt;** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] 
**Workflow** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | Ordered workflow steps (opaque authoring structure). | [optional] 
**ErrorHandling** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**Timeout** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**DirectoryIsolation** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**Concurrency** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**KnowledgeBase** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**GlobalAgent** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**CodePreamble** | **Dictionary&lt;string, Object&gt;** | Per-language code preamble config (opaque authoring structure). | [optional] 
**CreatedAt** | **long** | Creation time (epoch ms). | [optional] 
**UpdatedAt** | **long** | Last update time (epoch ms). | [optional] 
**Tags** | **List&lt;string&gt;** |  | [optional] 
**Category** | **string** |  | [optional] 
**FolderPath** | **string** | UI folder path. Empty/null means root. | [optional] 
**Module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] 
**Permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] 
**Recovery** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**Proxy** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**MarketplaceLink** | **Dictionary&lt;string, Object&gt;** | An arbitrary JSON object. | [optional] 
**SourceTemplateId** | **string** |  | [optional] 
**SourceTemplateVersion** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

