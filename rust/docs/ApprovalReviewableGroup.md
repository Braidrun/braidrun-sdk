# ApprovalReviewableGroup

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**source_var** | **String** |  | 
**output_var** | **String** |  | 
**title** | Option<**String**> |  | [optional]
**key_field** | Option<**String**> |  | [optional]
**columns** | Option<[**Vec<models::ReviewableActionColumnDto>**](ReviewableActionColumnDto.md)> |  | [optional]
**items** | Option<**Vec<serde_json::Value>**> | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional]
**items_count** | Option<**i32**> | Row count; preserved even when `items` is stripped. | [optional]
**source_path** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


