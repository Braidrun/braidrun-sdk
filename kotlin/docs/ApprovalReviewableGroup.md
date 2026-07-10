
# ApprovalReviewableGroup

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **name** | **kotlin.String** |  |  |
| **sourceVar** | **kotlin.String** |  |  |
| **outputVar** | **kotlin.String** |  |  |
| **title** | **kotlin.String** |  |  [optional] |
| **keyField** | **kotlin.String** |  |  [optional] |
| **columns** | [**kotlin.collections.List&lt;ReviewableActionColumnDto&gt;**](ReviewableActionColumnDto.md) |  |  [optional] |
| **items** | [**kotlin.collections.List&lt;kotlin.Any&gt;**](kotlin.Any.md) | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  |  [optional] |
| **itemsCount** | **kotlin.Int** | Row count; preserved even when &#x60;items&#x60; is stripped. |  [optional] |
| **sourcePath** | **kotlin.String** |  |  [optional] |



