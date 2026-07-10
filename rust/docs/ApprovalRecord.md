# ApprovalRecord

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**execution_id** | **String** |  | 
**workflow_id** | **String** |  | 
**workflow_name** | Option<**String**> |  | [optional]
**step_name** | **String** |  | 
**owner_id** | **String** |  | 
**status** | [**models::ApprovalStatusEnum**](ApprovalStatusEnum.md) |  | 
**approvers** | Option<**Vec<String>**> |  | [optional]
**approval_message** | Option<**String**> |  | [optional]
**timeout** | Option<**i64**> | Timeout in seconds. | [optional]
**decided_by** | Option<**String**> |  | [optional]
**decision_comment** | Option<**String**> |  | [optional]
**created_at** | Option<**i64**> |  | [optional]
**decided_at** | Option<**i64**> |  | [optional]
**expires_at** | Option<**i64**> |  | [optional]
**parent_step_path** | Option<**String**> |  | [optional]
**reviewable_groups** | Option<[**Vec<models::ApprovalReviewableGroup>**](ApprovalReviewableGroup.md)> |  | [optional]
**edited_items** | Option<[**std::collections::HashMap<String, Vec<serde_json::Value>>**](Vec.md)> | Approved item subset keyed by group name. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


