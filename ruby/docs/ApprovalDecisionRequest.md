# BraidrunSdk::ApprovalDecisionRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **comment** | **String** |  | [optional] |
| **edited_items** | **Hash&lt;String, Array&gt;** | Approved item subset keyed by group name. When omitted the engine uses the original items unchanged.  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ApprovalDecisionRequest.new(
  comment: null,
  edited_items: null
)
```

