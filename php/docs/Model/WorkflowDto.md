# WorkflowDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**name** | **string** |  |
**version** | **string** |  |
**description** | **string** |  |
**owner_id** | **string** |  | [optional]
**variables** | **array<string,string>** | A map of string keys to string values. | [optional]
**variable_types** | **array<string,string>** | A map of string keys to string values. | [optional]
**variable_tags** | **array<string,string>** | A map of string keys to string values. | [optional]
**agents** | **array<string,mixed>** | Agent definitions keyed by agent name (opaque authoring structure). | [optional]
**workflow** | **array[]** | Ordered workflow steps (opaque authoring structure). | [optional]
**error_handling** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**timeout** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**directory_isolation** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**concurrency** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**knowledge_base** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**global_agent** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**code_preamble** | **array<string,mixed>** | Per-language code preamble config (opaque authoring structure). | [optional]
**created_at** | **int** | Creation time (epoch ms). | [optional]
**updated_at** | **int** | Last update time (epoch ms). | [optional]
**tags** | **string[]** |  | [optional]
**category** | **string** |  | [optional]
**folder_path** | **string** | UI folder path. Empty/null means root. | [optional]
**module** | [**\OpenAPI\Client\Model\WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional]
**permissions** | [**\OpenAPI\Client\Model\WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional]
**recovery** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**proxy** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**marketplace_link** | **array<string,mixed>** | An arbitrary JSON object. | [optional]
**source_template_id** | **string** |  | [optional]
**source_template_version** | **string** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
