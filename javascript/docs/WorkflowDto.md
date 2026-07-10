# BraidrunSdk.WorkflowDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**version** | **String** |  | 
**description** | **String** |  | 
**ownerId** | **String** |  | [optional] 
**variables** | **{String: String}** | A map of string keys to string values. | [optional] 
**variableTypes** | **{String: String}** | A map of string keys to string values. | [optional] 
**variableTags** | **{String: String}** | A map of string keys to string values. | [optional] 
**agents** | **{String: Object}** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] 
**workflow** | **[Object]** | Ordered workflow steps (opaque authoring structure). | [optional] 
**errorHandling** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**timeout** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**directoryIsolation** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**concurrency** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**knowledgeBase** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**globalAgent** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**codePreamble** | **{String: Object}** | Per-language code preamble config (opaque authoring structure). | [optional] 
**createdAt** | **Number** | Creation time (epoch ms). | [optional] 
**updatedAt** | **Number** | Last update time (epoch ms). | [optional] 
**tags** | **[String]** |  | [optional] 
**category** | **String** |  | [optional] 
**folderPath** | **String** | UI folder path. Empty/null means root. | [optional] 
**module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] 
**permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] 
**recovery** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**proxy** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**marketplaceLink** | **{String: Object}** | An arbitrary JSON object. | [optional] 
**sourceTemplateId** | **String** |  | [optional] 
**sourceTemplateVersion** | **String** |  | [optional] 


