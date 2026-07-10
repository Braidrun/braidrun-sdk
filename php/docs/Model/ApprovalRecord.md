# ApprovalRecord

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**execution_id** | **string** |  |
**workflow_id** | **string** |  |
**workflow_name** | **string** |  | [optional]
**step_name** | **string** |  |
**owner_id** | **string** |  |
**status** | [**\OpenAPI\Client\Model\ApprovalStatusEnum**](ApprovalStatusEnum.md) |  |
**approvers** | **string[]** |  | [optional]
**approval_message** | **string** |  | [optional]
**timeout** | **int** | Timeout in seconds. | [optional]
**decided_by** | **string** |  | [optional]
**decision_comment** | **string** |  | [optional]
**created_at** | **int** |  | [optional]
**decided_at** | **int** |  | [optional]
**expires_at** | **int** |  | [optional]
**parent_step_path** | **string** |  | [optional]
**reviewable_groups** | [**\OpenAPI\Client\Model\ApprovalReviewableGroup[]**](ApprovalReviewableGroup.md) |  | [optional]
**edited_items** | **array<string,array>** | Approved item subset keyed by group name. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
