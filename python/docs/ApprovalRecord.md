# ApprovalRecord

A manual approval raised by an execution.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** |  | 
**execution_id** | **str** |  | 
**workflow_id** | **str** |  | 
**workflow_name** | **str** |  | [optional] 
**step_name** | **str** |  | 
**owner_id** | **str** |  | 
**status** | [**ApprovalStatusEnum**](ApprovalStatusEnum.md) |  | 
**approvers** | **List[str]** |  | [optional] 
**approval_message** | **str** |  | [optional] 
**timeout** | **int** | Timeout in seconds. | [optional] 
**decided_by** | **str** |  | [optional] 
**decision_comment** | **str** |  | [optional] 
**created_at** | **int** |  | [optional] 
**decided_at** | **int** |  | [optional] 
**expires_at** | **int** |  | [optional] 
**parent_step_path** | **str** |  | [optional] 
**reviewable_groups** | [**List[ApprovalReviewableGroup]**](ApprovalReviewableGroup.md) |  | [optional] 
**edited_items** | **Dict[str, List[object]]** | Approved item subset keyed by group name. | [optional] 

## Example

```python
from braidrun_sdk.models.approval_record import ApprovalRecord

# TODO update the JSON string below
json = "{}"
# create an instance of ApprovalRecord from a JSON string
approval_record_instance = ApprovalRecord.from_json(json)
# print the JSON string representation of the object
print(ApprovalRecord.to_json())

# convert the object into a dict
approval_record_dict = approval_record_instance.to_dict()
# create an instance of ApprovalRecord from a dict
approval_record_from_dict = ApprovalRecord.from_dict(approval_record_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


