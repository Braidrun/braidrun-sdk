

# ModelRegionRestrictedError

Returned when a workflow uses a model that is not permitted in the caller's region. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**error** | **String** |  |  |
|**code** | **String** |  |  |
|**countryCode** | **String** | The ISO country code that triggered the restriction. |  [optional] |
|**policy** | **String** | The policy that disallows the model. |  [optional] |
|**sourceUrl** | **String** | Reference URL for the policy. |  [optional] |



