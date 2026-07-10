# WorkflowDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**version** | **String** |  | 
**description** | **String** |  | 
**owner_id** | Option<**String**> |  | [optional]
**variables** | Option<**std::collections::HashMap<String, String>**> | A map of string keys to string values. | [optional]
**variable_types** | Option<**std::collections::HashMap<String, String>**> | A map of string keys to string values. | [optional]
**variable_tags** | Option<**std::collections::HashMap<String, String>**> | A map of string keys to string values. | [optional]
**agents** | Option<**std::collections::HashMap<String, serde_json::Value>**> | Agent definitions keyed by agent name (opaque authoring structure). | [optional]
**workflow** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | Ordered workflow steps (opaque authoring structure). | [optional]
**error_handling** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**timeout** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**directory_isolation** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**concurrency** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**knowledge_base** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**global_agent** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**code_preamble** | Option<**std::collections::HashMap<String, serde_json::Value>**> | Per-language code preamble config (opaque authoring structure). | [optional]
**created_at** | Option<**i64**> | Creation time (epoch ms). | [optional]
**updated_at** | Option<**i64**> | Last update time (epoch ms). | [optional]
**tags** | Option<**Vec<String>**> |  | [optional]
**category** | Option<**String**> |  | [optional]
**folder_path** | Option<**String**> | UI folder path. Empty/null means root. | [optional]
**module** | Option<[**models::WorkflowModuleContractDto**](WorkflowModuleContractDto.md)> |  | [optional]
**permissions** | Option<[**models::WorkflowPermissionsDto**](WorkflowPermissionsDto.md)> |  | [optional]
**recovery** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**proxy** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**marketplace_link** | Option<**std::collections::HashMap<String, serde_json::Value>**> | An arbitrary JSON object. | [optional]
**source_template_id** | Option<**String**> |  | [optional]
**source_template_version** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


