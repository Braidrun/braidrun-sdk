# BraidrunSdk::ApprovalReviewableGroup

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **source_var** | **String** |  |  |
| **output_var** | **String** |  |  |
| **title** | **String** |  | [optional] |
| **key_field** | **String** |  | [optional] |
| **columns** | [**Array&lt;ReviewableActionColumnDto&gt;**](ReviewableActionColumnDto.md) |  | [optional] |
| **items** | **Array&lt;Object&gt;** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional] |
| **items_count** | **Integer** | Row count; preserved even when &#x60;items&#x60; is stripped. | [optional] |
| **source_path** | **String** |  | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ApprovalReviewableGroup.new(
  name: null,
  source_var: null,
  output_var: null,
  title: null,
  key_field: null,
  columns: null,
  items: null,
  items_count: null,
  source_path: null
)
```

