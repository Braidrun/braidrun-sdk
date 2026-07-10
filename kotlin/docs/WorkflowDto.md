
# WorkflowDto

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **name** | **kotlin.String** |  |  |
| **version** | **kotlin.String** |  |  |
| **description** | **kotlin.String** |  |  |
| **ownerId** | **kotlin.String** |  |  [optional] |
| **variables** | **kotlin.collections.Map&lt;kotlin.String, kotlin.String&gt;** | A map of string keys to string values. |  [optional] |
| **variableTypes** | **kotlin.collections.Map&lt;kotlin.String, kotlin.String&gt;** | A map of string keys to string values. |  [optional] |
| **variableTags** | **kotlin.collections.Map&lt;kotlin.String, kotlin.String&gt;** | A map of string keys to string values. |  [optional] |
| **agents** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | Agent definitions keyed by agent name (opaque authoring structure). |  [optional] |
| **workflow** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Ordered workflow steps (opaque authoring structure). |  [optional] |
| **errorHandling** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **timeout** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **directoryIsolation** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **concurrency** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **knowledgeBase** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **globalAgent** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **codePreamble** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | Per-language code preamble config (opaque authoring structure). |  [optional] |
| **createdAt** | **kotlin.Long** | Creation time (epoch ms). |  [optional] |
| **updatedAt** | **kotlin.Long** | Last update time (epoch ms). |  [optional] |
| **tags** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **category** | **kotlin.String** |  |  [optional] |
| **folderPath** | **kotlin.String** | UI folder path. Empty/null means root. |  [optional] |
| **module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  |  [optional] |
| **permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  |  [optional] |
| **recovery** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **proxy** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **marketplaceLink** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | An arbitrary JSON object. |  [optional] |
| **sourceTemplateId** | **kotlin.String** |  |  [optional] |
| **sourceTemplateVersion** | **kotlin.String** |  |  [optional] |



