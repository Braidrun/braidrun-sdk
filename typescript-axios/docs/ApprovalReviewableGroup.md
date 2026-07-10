# ApprovalReviewableGroup

A group of items to review within an approval.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  | [default to undefined]
**sourceVar** | **string** |  | [default to undefined]
**outputVar** | **string** |  | [default to undefined]
**title** | **string** |  | [optional] [default to undefined]
**keyField** | **string** |  | [optional] [default to undefined]
**columns** | [**Array&lt;ReviewableActionColumnDto&gt;**](ReviewableActionColumnDto.md) |  | [optional] [default to undefined]
**items** | **Array&lt;any&gt;** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items.  | [optional] [default to undefined]
**itemsCount** | **number** | Row count; preserved even when &#x60;items&#x60; is stripped. | [optional] [default to undefined]
**sourcePath** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { ApprovalReviewableGroup } from 'braidrun-sdk-axios';

const instance: ApprovalReviewableGroup = {
    name,
    sourceVar,
    outputVar,
    title,
    keyField,
    columns,
    items,
    itemsCount,
    sourcePath,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
