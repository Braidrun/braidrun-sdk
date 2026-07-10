# ApprovalReviewableGroup

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  |
**source_var** | **string** |  |
**output_var** | **string** |  |
**title** | **string** |  | [optional]
**key_field** | **string** |  | [optional]
**columns** | [**\OpenAPI\Client\Model\ReviewableActionColumnDto[]**](ReviewableActionColumnDto.md) |  | [optional]
**items** | **mixed[]** | Full item array. Note: list endpoints strip this to an empty array to reduce payload size; fetch a single approval for the full items. | [optional]
**items_count** | **int** | Row count; preserved even when &#x60;items&#x60; is stripped. | [optional]
**source_path** | **string** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
