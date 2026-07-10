# ApprovalDecisionRequest

Optional payload attached to an approve/reject decision.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**comment** | **str** |  | [optional] 
**edited_items** | **Dict[str, List[object]]** | Approved item subset keyed by group name. When omitted the engine uses the original items unchanged.  | [optional] 

## Example

```python
from braidrun_sdk.models.approval_decision_request import ApprovalDecisionRequest

# TODO update the JSON string below
json = "{}"
# create an instance of ApprovalDecisionRequest from a JSON string
approval_decision_request_instance = ApprovalDecisionRequest.from_json(json)
# print the JSON string representation of the object
print(ApprovalDecisionRequest.to_json())

# convert the object into a dict
approval_decision_request_dict = approval_decision_request_instance.to_dict()
# create an instance of ApprovalDecisionRequest from a dict
approval_decision_request_from_dict = ApprovalDecisionRequest.from_dict(approval_decision_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


