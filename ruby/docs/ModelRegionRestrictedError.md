# BraidrunSdk::ModelRegionRestrictedError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **error** | **String** |  |  |
| **code** | **String** |  |  |
| **country_code** | **String** | The ISO country code that triggered the restriction. | [optional] |
| **policy** | **String** | The policy that disallows the model. | [optional] |
| **source_url** | **String** | Reference URL for the policy. | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ModelRegionRestrictedError.new(
  error: null,
  code: model_region_restricted,
  country_code: null,
  policy: null,
  source_url: null
)
```

