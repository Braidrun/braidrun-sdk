# WorkflowDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**version** | **String** |  | 
**description** | **String** |  | 
**ownerId** | **String** |  | [optional] 
**variables** | **[String: String]** | A map of string keys to string values. | [optional] 
**variableTypes** | **[String: String]** | A map of string keys to string values. | [optional] 
**variableTags** | **[String: String]** | A map of string keys to string values. | [optional] 
**agents** | **[String: AnyCodable]** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] 
**workflow** | [Dictionary] | Ordered workflow steps (opaque authoring structure). | [optional] 
**errorHandling** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**timeout** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**directoryIsolation** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**concurrency** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**knowledgeBase** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**globalAgent** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**codePreamble** | **[String: AnyCodable]** | Per-language code preamble config (opaque authoring structure). | [optional] 
**createdAt** | **Int64** | Creation time (epoch ms). | [optional] 
**updatedAt** | **Int64** | Last update time (epoch ms). | [optional] 
**tags** | **[String]** |  | [optional] 
**category** | **String** |  | [optional] 
**folderPath** | **String** | UI folder path. Empty/null means root. | [optional] 
**module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] 
**permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] 
**recovery** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**proxy** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**marketplaceLink** | **[String: AnyCodable]** | An arbitrary JSON object. | [optional] 
**sourceTemplateId** | **String** |  | [optional] 
**sourceTemplateVersion** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


