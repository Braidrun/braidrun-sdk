

# ApprovalWebhookRequest

Body for recording an approval decision via webhook.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**approvalId** | **String** |  |  |
|**decision** | [**DecisionEnum**](#DecisionEnum) |  |  |
|**comment** | **String** |  |  [optional] |



## Enum: DecisionEnum

| Name | Value |
|---- | -----|
| APPROVE | &quot;approve&quot; |
| REJECT | &quot;reject&quot; |



