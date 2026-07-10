# BraidrunSdk::ModuleInputSpecDto

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **type** | **String** |  | [optional][default to &#39;string&#39;] |
| **required** | **Boolean** |  | [optional] |
| **default** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **example** | **String** |  | [optional] |
| **maps_to_variable** | **String** |  | [optional] |
| **allowed_values** | **Array&lt;String&gt;** |  | [optional] |
| **min** | **Float** |  | [optional] |
| **max** | **Float** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ModuleInputSpecDto.new(
  name: null,
  type: null,
  required: null,
  default: null,
  description: null,
  example: null,
  maps_to_variable: null,
  allowed_values: null,
  min: null,
  max: null
)
```

