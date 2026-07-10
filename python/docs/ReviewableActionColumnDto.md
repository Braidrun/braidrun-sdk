# ReviewableActionColumnDto


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**key** | **str** |  | 
**label** | **str** |  | [optional] 
**type** | **str** |  | [optional] [default to 'string']
**editable** | **bool** |  | [optional] 

## Example

```python
from braidrun_sdk.models.reviewable_action_column_dto import ReviewableActionColumnDto

# TODO update the JSON string below
json = "{}"
# create an instance of ReviewableActionColumnDto from a JSON string
reviewable_action_column_dto_instance = ReviewableActionColumnDto.from_json(json)
# print the JSON string representation of the object
print(ReviewableActionColumnDto.to_json())

# convert the object into a dict
reviewable_action_column_dto_dict = reviewable_action_column_dto_instance.to_dict()
# create an instance of ReviewableActionColumnDto from a dict
reviewable_action_column_dto_from_dict = ReviewableActionColumnDto.from_dict(reviewable_action_column_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


