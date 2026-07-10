# BraidrunSdk::WorkflowDto

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **version** | **String** |  |  |
| **description** | **String** |  |  |
| **owner_id** | **String** |  | [optional] |
| **variables** | **Hash&lt;String, String&gt;** | A map of string keys to string values. | [optional] |
| **variable_types** | **Hash&lt;String, String&gt;** | A map of string keys to string values. | [optional] |
| **variable_tags** | **Hash&lt;String, String&gt;** | A map of string keys to string values. | [optional] |
| **agents** | **Hash&lt;String, Object&gt;** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] |
| **workflow** | **Array&lt;Hash&gt;** | Ordered workflow steps (opaque authoring structure). | [optional] |
| **error_handling** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **timeout** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **directory_isolation** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **concurrency** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **knowledge_base** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **global_agent** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **code_preamble** | **Hash&lt;String, Object&gt;** | Per-language code preamble config (opaque authoring structure). | [optional] |
| **created_at** | **Integer** | Creation time (epoch ms). | [optional] |
| **updated_at** | **Integer** | Last update time (epoch ms). | [optional] |
| **tags** | **Array&lt;String&gt;** |  | [optional] |
| **category** | **String** |  | [optional] |
| **folder_path** | **String** | UI folder path. Empty/null means root. | [optional] |
| **_module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] |
| **permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] |
| **recovery** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **proxy** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **marketplace_link** | **Hash&lt;String, Object&gt;** | An arbitrary JSON object. | [optional] |
| **source_template_id** | **String** |  | [optional] |
| **source_template_version** | **String** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::WorkflowDto.new(
  id: null,
  name: null,
  version: null,
  description: null,
  owner_id: null,
  variables: null,
  variable_types: null,
  variable_tags: null,
  agents: null,
  workflow: null,
  error_handling: null,
  timeout: null,
  directory_isolation: null,
  concurrency: null,
  knowledge_base: null,
  global_agent: null,
  code_preamble: null,
  created_at: null,
  updated_at: null,
  tags: null,
  category: null,
  folder_path: null,
  _module: null,
  permissions: null,
  recovery: null,
  proxy: null,
  marketplace_link: null,
  source_template_id: null,
  source_template_version: null
)
```

