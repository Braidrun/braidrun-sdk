# ApprovalReviewableGroup

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**sourceVar** | **String** |  | 
**outputVar** | **String** |  | 
**title** | **String** |  | [optional] 
**keyField** | **String** |  | [optional] 
**columns** | [ReviewableActionColumnDto] |  | [optional] 
**items** | **[AnyCodable]** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional] 
**itemsCount** | **Int** | Row count; preserved even when &#x60;items&#x60; is stripped. | [optional] 
**sourcePath** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


