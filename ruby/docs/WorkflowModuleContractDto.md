# BraidrunSdk::WorkflowModuleContractDto

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** |  | [optional] |
| **display_name** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **category** | **String** |  | [optional] |
| **icon** | **String** |  | [optional] |
| **tags** | **Array&lt;String&gt;** |  | [optional] |
| **inputs** | [**Array&lt;ModuleInputSpecDto&gt;**](ModuleInputSpecDto.md) |  | [optional] |
| **outputs** | [**Array&lt;ModuleOutputSpecDto&gt;**](ModuleOutputSpecDto.md) |  | [optional] |
| **contract_version** | **String** |  | [optional] |
| **deprecated** | **Boolean** |  | [optional] |
| **deprecation_note** | **String** |  | [optional] |
| **examples** | [**Array&lt;ModuleUsageExampleDto&gt;**](ModuleUsageExampleDto.md) |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::WorkflowModuleContractDto.new(
  enabled: null,
  display_name: null,
  description: null,
  category: null,
  icon: null,
  tags: null,
  inputs: null,
  outputs: null,
  contract_version: null,
  deprecated: null,
  deprecation_note: null,
  examples: null
)
```

