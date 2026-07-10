# BraidrunSdk::ApprovalRecord

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **execution_id** | **String** |  |  |
| **workflow_id** | **String** |  |  |
| **workflow_name** | **String** |  | [optional] |
| **step_name** | **String** |  |  |
| **owner_id** | **String** |  |  |
| **status** | [**ApprovalStatusEnum**](ApprovalStatusEnum.md) |  |  |
| **approvers** | **Array&lt;String&gt;** |  | [optional] |
| **approval_message** | **String** |  | [optional] |
| **timeout** | **Integer** | Timeout in seconds. | [optional] |
| **decided_by** | **String** |  | [optional] |
| **decision_comment** | **String** |  | [optional] |
| **created_at** | **Integer** |  | [optional] |
| **decided_at** | **Integer** |  | [optional] |
| **expires_at** | **Integer** |  | [optional] |
| **parent_step_path** | **String** |  | [optional] |
| **reviewable_groups** | [**Array&lt;ApprovalReviewableGroup&gt;**](ApprovalReviewableGroup.md) |  | [optional] |
| **edited_items** | **Hash&lt;String, Array&gt;** | Approved item subset keyed by group name. | [optional] |

## Example

```ruby
require 'braidrun_sdk'

instance = BraidrunSdk::ApprovalRecord.new(
  id: null,
  execution_id: null,
  workflow_id: null,
  workflow_name: null,
  step_name: null,
  owner_id: null,
  status: null,
  approvers: null,
  approval_message: null,
  timeout: null,
  decided_by: null,
  decision_comment: null,
  created_at: null,
  decided_at: null,
  expires_at: null,
  parent_step_path: null,
  reviewable_groups: null,
  edited_items: null
)
```

