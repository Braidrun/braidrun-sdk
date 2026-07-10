

# WorkflowDto

A workflow definition. The top-level, integration-relevant fields are typed here; the deeply-nested authoring structures (`agents`, `workflow` steps, and the various config blocks) are represented as opaque JSON objects because they are internal to the workflow editor and not part of the stable API contract. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**name** | **String** |  |  |
|**version** | **String** |  |  |
|**description** | **String** |  |  |
|**ownerId** | **String** |  |  [optional] |
|**variables** | **Map&lt;String, String&gt;** | A map of string keys to string values. |  [optional] |
|**variableTypes** | **Map&lt;String, String&gt;** | A map of string keys to string values. |  [optional] |
|**variableTags** | **Map&lt;String, String&gt;** | A map of string keys to string values. |  [optional] |
|**agents** | **Map&lt;String, Object&gt;** | Agent definitions keyed by agent name (opaque authoring structure). |  [optional] |
|**workflow** | **List&lt;Map&lt;String, Object&gt;&gt;** | Ordered workflow steps (opaque authoring structure). |  [optional] |
|**errorHandling** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**timeout** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**directoryIsolation** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**concurrency** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**knowledgeBase** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**globalAgent** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**codePreamble** | **Map&lt;String, Object&gt;** | Per-language code preamble config (opaque authoring structure). |  [optional] |
|**createdAt** | **Long** | Creation time (epoch ms). |  [optional] |
|**updatedAt** | **Long** | Last update time (epoch ms). |  [optional] |
|**tags** | **List&lt;String&gt;** |  |  [optional] |
|**category** | **String** |  |  [optional] |
|**folderPath** | **String** | UI folder path. Empty/null means root. |  [optional] |
|**module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  |  [optional] |
|**permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  |  [optional] |
|**recovery** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**proxy** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**marketplaceLink** | **Map&lt;String, Object&gt;** | An arbitrary JSON object. |  [optional] |
|**sourceTemplateId** | **String** |  |  [optional] |
|**sourceTemplateVersion** | **String** |  |  [optional] |



