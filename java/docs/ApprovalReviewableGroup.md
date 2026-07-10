

# ApprovalReviewableGroup

A group of items to review within an approval.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**name** | **String** |  |  |
|**sourceVar** | **String** |  |  |
|**outputVar** | **String** |  |  |
|**title** | **String** |  |  [optional] |
|**keyField** | **String** |  |  [optional] |
|**columns** | [**List&lt;ReviewableActionColumnDto&gt;**](ReviewableActionColumnDto.md) |  |  [optional] |
|**items** | **List&lt;Object&gt;** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  |  [optional] |
|**itemsCount** | **Integer** | Row count; preserved even when &#x60;items&#x60; is stripped. |  [optional] |
|**sourcePath** | **String** |  |  [optional] |



