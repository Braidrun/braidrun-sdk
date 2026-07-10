
# ApprovalReviewableGroup

A group of items to review within an approval.

## Properties

Name | Type
------------ | -------------
`name` | string
`sourceVar` | string
`outputVar` | string
`title` | string
`keyField` | string
`columns` | [Array&lt;ReviewableActionColumnDto&gt;](ReviewableActionColumnDto.md)
`items` | Array&lt;any&gt;
`itemsCount` | number
`sourcePath` | string

## Example

```typescript
import type { ApprovalReviewableGroup } from 'braidrun-sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "sourceVar": null,
  "outputVar": null,
  "title": null,
  "keyField": null,
  "columns": null,
  "items": null,
  "itemsCount": null,
  "sourcePath": null,
} satisfies ApprovalReviewableGroup

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ApprovalReviewableGroup
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


