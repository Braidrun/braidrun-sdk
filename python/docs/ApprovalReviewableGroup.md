# ApprovalReviewableGroup

A group of items to review within an approval.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** |  | 
**source_var** | **str** |  | 
**output_var** | **str** |  | 
**title** | **str** |  | [optional] 
**key_field** | **str** |  | [optional] 
**columns** | [**List[ReviewableActionColumnDto]**](ReviewableActionColumnDto.md) |  | [optional] 
**items** | **List[object]** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional] 
**items_count** | **int** | Row count; preserved even when &#x60;items&#x60; is stripped. | [optional] 
**source_path** | **str** |  | [optional] 

## Example

```python
from braidrun_sdk.models.approval_reviewable_group import ApprovalReviewableGroup

# TODO update the JSON string below
json = "{}"
# create an instance of ApprovalReviewableGroup from a JSON string
approval_reviewable_group_instance = ApprovalReviewableGroup.from_json(json)
# print the JSON string representation of the object
print(ApprovalReviewableGroup.to_json())

# convert the object into a dict
approval_reviewable_group_dict = approval_reviewable_group_instance.to_dict()
# create an instance of ApprovalReviewableGroup from a dict
approval_reviewable_group_from_dict = ApprovalReviewableGroup.from_dict(approval_reviewable_group_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


