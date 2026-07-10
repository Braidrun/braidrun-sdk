# Braidrun.Sdk.Model.ApprovalReviewableGroup
A group of items to review within an approval.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** |  | 
**SourceVar** | **string** |  | 
**OutputVar** | **string** |  | 
**Title** | **string** |  | [optional] 
**KeyField** | **string** |  | [optional] 
**Columns** | [**List&lt;ReviewableActionColumnDto&gt;**](ReviewableActionColumnDto.md) |  | [optional] 
**Items** | **List&lt;Object&gt;** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional] 
**ItemsCount** | **int** | Row count; preserved even when &#x60;items&#x60; is stripped. | [optional] 
**SourcePath** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

