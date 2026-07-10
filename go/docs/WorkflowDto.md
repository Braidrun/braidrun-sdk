# WorkflowDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Name** | **string** |  | 
**Version** | **string** |  | 
**Description** | **string** |  | 
**OwnerId** | Pointer to **string** |  | [optional] 
**Variables** | Pointer to **map[string]string** | A map of string keys to string values. | [optional] 
**VariableTypes** | Pointer to **map[string]string** | A map of string keys to string values. | [optional] 
**VariableTags** | Pointer to **map[string]string** | A map of string keys to string values. | [optional] 
**Agents** | Pointer to **map[string]interface{}** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] 
**Workflow** | Pointer to **[]map[string]interface{}** | Ordered workflow steps (opaque authoring structure). | [optional] 
**ErrorHandling** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**Timeout** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**DirectoryIsolation** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**Concurrency** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**KnowledgeBase** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**GlobalAgent** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**CodePreamble** | Pointer to **map[string]interface{}** | Per-language code preamble config (opaque authoring structure). | [optional] 
**CreatedAt** | Pointer to **int64** | Creation time (epoch ms). | [optional] 
**UpdatedAt** | Pointer to **int64** | Last update time (epoch ms). | [optional] 
**Tags** | Pointer to **[]string** |  | [optional] 
**Category** | Pointer to **NullableString** |  | [optional] 
**FolderPath** | Pointer to **NullableString** | UI folder path. Empty/null means root. | [optional] 
**Module** | Pointer to [**NullableWorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] 
**Permissions** | Pointer to [**NullableWorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] 
**Recovery** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**Proxy** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**MarketplaceLink** | Pointer to **map[string]interface{}** | An arbitrary JSON object. | [optional] 
**SourceTemplateId** | Pointer to **NullableString** |  | [optional] 
**SourceTemplateVersion** | Pointer to **NullableString** |  | [optional] 

## Methods

### NewWorkflowDto

`func NewWorkflowDto(id string, name string, version string, description string, ) *WorkflowDto`

NewWorkflowDto instantiates a new WorkflowDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWorkflowDtoWithDefaults

`func NewWorkflowDtoWithDefaults() *WorkflowDto`

NewWorkflowDtoWithDefaults instantiates a new WorkflowDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *WorkflowDto) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *WorkflowDto) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *WorkflowDto) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *WorkflowDto) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *WorkflowDto) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *WorkflowDto) SetName(v string)`

SetName sets Name field to given value.


### GetVersion

`func (o *WorkflowDto) GetVersion() string`

GetVersion returns the Version field if non-nil, zero value otherwise.

### GetVersionOk

`func (o *WorkflowDto) GetVersionOk() (*string, bool)`

GetVersionOk returns a tuple with the Version field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVersion

`func (o *WorkflowDto) SetVersion(v string)`

SetVersion sets Version field to given value.


### GetDescription

`func (o *WorkflowDto) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *WorkflowDto) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *WorkflowDto) SetDescription(v string)`

SetDescription sets Description field to given value.


### GetOwnerId

`func (o *WorkflowDto) GetOwnerId() string`

GetOwnerId returns the OwnerId field if non-nil, zero value otherwise.

### GetOwnerIdOk

`func (o *WorkflowDto) GetOwnerIdOk() (*string, bool)`

GetOwnerIdOk returns a tuple with the OwnerId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOwnerId

`func (o *WorkflowDto) SetOwnerId(v string)`

SetOwnerId sets OwnerId field to given value.

### HasOwnerId

`func (o *WorkflowDto) HasOwnerId() bool`

HasOwnerId returns a boolean if a field has been set.

### GetVariables

`func (o *WorkflowDto) GetVariables() map[string]string`

GetVariables returns the Variables field if non-nil, zero value otherwise.

### GetVariablesOk

`func (o *WorkflowDto) GetVariablesOk() (*map[string]string, bool)`

GetVariablesOk returns a tuple with the Variables field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariables

`func (o *WorkflowDto) SetVariables(v map[string]string)`

SetVariables sets Variables field to given value.

### HasVariables

`func (o *WorkflowDto) HasVariables() bool`

HasVariables returns a boolean if a field has been set.

### GetVariableTypes

`func (o *WorkflowDto) GetVariableTypes() map[string]string`

GetVariableTypes returns the VariableTypes field if non-nil, zero value otherwise.

### GetVariableTypesOk

`func (o *WorkflowDto) GetVariableTypesOk() (*map[string]string, bool)`

GetVariableTypesOk returns a tuple with the VariableTypes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariableTypes

`func (o *WorkflowDto) SetVariableTypes(v map[string]string)`

SetVariableTypes sets VariableTypes field to given value.

### HasVariableTypes

`func (o *WorkflowDto) HasVariableTypes() bool`

HasVariableTypes returns a boolean if a field has been set.

### GetVariableTags

`func (o *WorkflowDto) GetVariableTags() map[string]string`

GetVariableTags returns the VariableTags field if non-nil, zero value otherwise.

### GetVariableTagsOk

`func (o *WorkflowDto) GetVariableTagsOk() (*map[string]string, bool)`

GetVariableTagsOk returns a tuple with the VariableTags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariableTags

`func (o *WorkflowDto) SetVariableTags(v map[string]string)`

SetVariableTags sets VariableTags field to given value.

### HasVariableTags

`func (o *WorkflowDto) HasVariableTags() bool`

HasVariableTags returns a boolean if a field has been set.

### GetAgents

`func (o *WorkflowDto) GetAgents() map[string]interface{}`

GetAgents returns the Agents field if non-nil, zero value otherwise.

### GetAgentsOk

`func (o *WorkflowDto) GetAgentsOk() (*map[string]interface{}, bool)`

GetAgentsOk returns a tuple with the Agents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgents

`func (o *WorkflowDto) SetAgents(v map[string]interface{})`

SetAgents sets Agents field to given value.

### HasAgents

`func (o *WorkflowDto) HasAgents() bool`

HasAgents returns a boolean if a field has been set.

### GetWorkflow

`func (o *WorkflowDto) GetWorkflow() []map[string]interface{}`

GetWorkflow returns the Workflow field if non-nil, zero value otherwise.

### GetWorkflowOk

`func (o *WorkflowDto) GetWorkflowOk() (*[]map[string]interface{}, bool)`

GetWorkflowOk returns a tuple with the Workflow field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkflow

`func (o *WorkflowDto) SetWorkflow(v []map[string]interface{})`

SetWorkflow sets Workflow field to given value.

### HasWorkflow

`func (o *WorkflowDto) HasWorkflow() bool`

HasWorkflow returns a boolean if a field has been set.

### GetErrorHandling

`func (o *WorkflowDto) GetErrorHandling() map[string]interface{}`

GetErrorHandling returns the ErrorHandling field if non-nil, zero value otherwise.

### GetErrorHandlingOk

`func (o *WorkflowDto) GetErrorHandlingOk() (*map[string]interface{}, bool)`

GetErrorHandlingOk returns a tuple with the ErrorHandling field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetErrorHandling

`func (o *WorkflowDto) SetErrorHandling(v map[string]interface{})`

SetErrorHandling sets ErrorHandling field to given value.

### HasErrorHandling

`func (o *WorkflowDto) HasErrorHandling() bool`

HasErrorHandling returns a boolean if a field has been set.

### SetErrorHandlingNil

`func (o *WorkflowDto) SetErrorHandlingNil(b bool)`

 SetErrorHandlingNil sets the value for ErrorHandling to be an explicit nil

### UnsetErrorHandling
`func (o *WorkflowDto) UnsetErrorHandling()`

UnsetErrorHandling ensures that no value is present for ErrorHandling, not even an explicit nil
### GetTimeout

`func (o *WorkflowDto) GetTimeout() map[string]interface{}`

GetTimeout returns the Timeout field if non-nil, zero value otherwise.

### GetTimeoutOk

`func (o *WorkflowDto) GetTimeoutOk() (*map[string]interface{}, bool)`

GetTimeoutOk returns a tuple with the Timeout field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTimeout

`func (o *WorkflowDto) SetTimeout(v map[string]interface{})`

SetTimeout sets Timeout field to given value.

### HasTimeout

`func (o *WorkflowDto) HasTimeout() bool`

HasTimeout returns a boolean if a field has been set.

### SetTimeoutNil

`func (o *WorkflowDto) SetTimeoutNil(b bool)`

 SetTimeoutNil sets the value for Timeout to be an explicit nil

### UnsetTimeout
`func (o *WorkflowDto) UnsetTimeout()`

UnsetTimeout ensures that no value is present for Timeout, not even an explicit nil
### GetDirectoryIsolation

`func (o *WorkflowDto) GetDirectoryIsolation() map[string]interface{}`

GetDirectoryIsolation returns the DirectoryIsolation field if non-nil, zero value otherwise.

### GetDirectoryIsolationOk

`func (o *WorkflowDto) GetDirectoryIsolationOk() (*map[string]interface{}, bool)`

GetDirectoryIsolationOk returns a tuple with the DirectoryIsolation field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDirectoryIsolation

`func (o *WorkflowDto) SetDirectoryIsolation(v map[string]interface{})`

SetDirectoryIsolation sets DirectoryIsolation field to given value.

### HasDirectoryIsolation

`func (o *WorkflowDto) HasDirectoryIsolation() bool`

HasDirectoryIsolation returns a boolean if a field has been set.

### SetDirectoryIsolationNil

`func (o *WorkflowDto) SetDirectoryIsolationNil(b bool)`

 SetDirectoryIsolationNil sets the value for DirectoryIsolation to be an explicit nil

### UnsetDirectoryIsolation
`func (o *WorkflowDto) UnsetDirectoryIsolation()`

UnsetDirectoryIsolation ensures that no value is present for DirectoryIsolation, not even an explicit nil
### GetConcurrency

`func (o *WorkflowDto) GetConcurrency() map[string]interface{}`

GetConcurrency returns the Concurrency field if non-nil, zero value otherwise.

### GetConcurrencyOk

`func (o *WorkflowDto) GetConcurrencyOk() (*map[string]interface{}, bool)`

GetConcurrencyOk returns a tuple with the Concurrency field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConcurrency

`func (o *WorkflowDto) SetConcurrency(v map[string]interface{})`

SetConcurrency sets Concurrency field to given value.

### HasConcurrency

`func (o *WorkflowDto) HasConcurrency() bool`

HasConcurrency returns a boolean if a field has been set.

### SetConcurrencyNil

`func (o *WorkflowDto) SetConcurrencyNil(b bool)`

 SetConcurrencyNil sets the value for Concurrency to be an explicit nil

### UnsetConcurrency
`func (o *WorkflowDto) UnsetConcurrency()`

UnsetConcurrency ensures that no value is present for Concurrency, not even an explicit nil
### GetKnowledgeBase

`func (o *WorkflowDto) GetKnowledgeBase() map[string]interface{}`

GetKnowledgeBase returns the KnowledgeBase field if non-nil, zero value otherwise.

### GetKnowledgeBaseOk

`func (o *WorkflowDto) GetKnowledgeBaseOk() (*map[string]interface{}, bool)`

GetKnowledgeBaseOk returns a tuple with the KnowledgeBase field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKnowledgeBase

`func (o *WorkflowDto) SetKnowledgeBase(v map[string]interface{})`

SetKnowledgeBase sets KnowledgeBase field to given value.

### HasKnowledgeBase

`func (o *WorkflowDto) HasKnowledgeBase() bool`

HasKnowledgeBase returns a boolean if a field has been set.

### SetKnowledgeBaseNil

`func (o *WorkflowDto) SetKnowledgeBaseNil(b bool)`

 SetKnowledgeBaseNil sets the value for KnowledgeBase to be an explicit nil

### UnsetKnowledgeBase
`func (o *WorkflowDto) UnsetKnowledgeBase()`

UnsetKnowledgeBase ensures that no value is present for KnowledgeBase, not even an explicit nil
### GetGlobalAgent

`func (o *WorkflowDto) GetGlobalAgent() map[string]interface{}`

GetGlobalAgent returns the GlobalAgent field if non-nil, zero value otherwise.

### GetGlobalAgentOk

`func (o *WorkflowDto) GetGlobalAgentOk() (*map[string]interface{}, bool)`

GetGlobalAgentOk returns a tuple with the GlobalAgent field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGlobalAgent

`func (o *WorkflowDto) SetGlobalAgent(v map[string]interface{})`

SetGlobalAgent sets GlobalAgent field to given value.

### HasGlobalAgent

`func (o *WorkflowDto) HasGlobalAgent() bool`

HasGlobalAgent returns a boolean if a field has been set.

### SetGlobalAgentNil

`func (o *WorkflowDto) SetGlobalAgentNil(b bool)`

 SetGlobalAgentNil sets the value for GlobalAgent to be an explicit nil

### UnsetGlobalAgent
`func (o *WorkflowDto) UnsetGlobalAgent()`

UnsetGlobalAgent ensures that no value is present for GlobalAgent, not even an explicit nil
### GetCodePreamble

`func (o *WorkflowDto) GetCodePreamble() map[string]interface{}`

GetCodePreamble returns the CodePreamble field if non-nil, zero value otherwise.

### GetCodePreambleOk

`func (o *WorkflowDto) GetCodePreambleOk() (*map[string]interface{}, bool)`

GetCodePreambleOk returns a tuple with the CodePreamble field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCodePreamble

`func (o *WorkflowDto) SetCodePreamble(v map[string]interface{})`

SetCodePreamble sets CodePreamble field to given value.

### HasCodePreamble

`func (o *WorkflowDto) HasCodePreamble() bool`

HasCodePreamble returns a boolean if a field has been set.

### SetCodePreambleNil

`func (o *WorkflowDto) SetCodePreambleNil(b bool)`

 SetCodePreambleNil sets the value for CodePreamble to be an explicit nil

### UnsetCodePreamble
`func (o *WorkflowDto) UnsetCodePreamble()`

UnsetCodePreamble ensures that no value is present for CodePreamble, not even an explicit nil
### GetCreatedAt

`func (o *WorkflowDto) GetCreatedAt() int64`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *WorkflowDto) GetCreatedAtOk() (*int64, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *WorkflowDto) SetCreatedAt(v int64)`

SetCreatedAt sets CreatedAt field to given value.

### HasCreatedAt

`func (o *WorkflowDto) HasCreatedAt() bool`

HasCreatedAt returns a boolean if a field has been set.

### GetUpdatedAt

`func (o *WorkflowDto) GetUpdatedAt() int64`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### GetUpdatedAtOk

`func (o *WorkflowDto) GetUpdatedAtOk() (*int64, bool)`

GetUpdatedAtOk returns a tuple with the UpdatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUpdatedAt

`func (o *WorkflowDto) SetUpdatedAt(v int64)`

SetUpdatedAt sets UpdatedAt field to given value.

### HasUpdatedAt

`func (o *WorkflowDto) HasUpdatedAt() bool`

HasUpdatedAt returns a boolean if a field has been set.

### GetTags

`func (o *WorkflowDto) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *WorkflowDto) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *WorkflowDto) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *WorkflowDto) HasTags() bool`

HasTags returns a boolean if a field has been set.

### GetCategory

`func (o *WorkflowDto) GetCategory() string`

GetCategory returns the Category field if non-nil, zero value otherwise.

### GetCategoryOk

`func (o *WorkflowDto) GetCategoryOk() (*string, bool)`

GetCategoryOk returns a tuple with the Category field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCategory

`func (o *WorkflowDto) SetCategory(v string)`

SetCategory sets Category field to given value.

### HasCategory

`func (o *WorkflowDto) HasCategory() bool`

HasCategory returns a boolean if a field has been set.

### SetCategoryNil

`func (o *WorkflowDto) SetCategoryNil(b bool)`

 SetCategoryNil sets the value for Category to be an explicit nil

### UnsetCategory
`func (o *WorkflowDto) UnsetCategory()`

UnsetCategory ensures that no value is present for Category, not even an explicit nil
### GetFolderPath

`func (o *WorkflowDto) GetFolderPath() string`

GetFolderPath returns the FolderPath field if non-nil, zero value otherwise.

### GetFolderPathOk

`func (o *WorkflowDto) GetFolderPathOk() (*string, bool)`

GetFolderPathOk returns a tuple with the FolderPath field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFolderPath

`func (o *WorkflowDto) SetFolderPath(v string)`

SetFolderPath sets FolderPath field to given value.

### HasFolderPath

`func (o *WorkflowDto) HasFolderPath() bool`

HasFolderPath returns a boolean if a field has been set.

### SetFolderPathNil

`func (o *WorkflowDto) SetFolderPathNil(b bool)`

 SetFolderPathNil sets the value for FolderPath to be an explicit nil

### UnsetFolderPath
`func (o *WorkflowDto) UnsetFolderPath()`

UnsetFolderPath ensures that no value is present for FolderPath, not even an explicit nil
### GetModule

`func (o *WorkflowDto) GetModule() WorkflowModuleContractDto`

GetModule returns the Module field if non-nil, zero value otherwise.

### GetModuleOk

`func (o *WorkflowDto) GetModuleOk() (*WorkflowModuleContractDto, bool)`

GetModuleOk returns a tuple with the Module field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModule

`func (o *WorkflowDto) SetModule(v WorkflowModuleContractDto)`

SetModule sets Module field to given value.

### HasModule

`func (o *WorkflowDto) HasModule() bool`

HasModule returns a boolean if a field has been set.

### SetModuleNil

`func (o *WorkflowDto) SetModuleNil(b bool)`

 SetModuleNil sets the value for Module to be an explicit nil

### UnsetModule
`func (o *WorkflowDto) UnsetModule()`

UnsetModule ensures that no value is present for Module, not even an explicit nil
### GetPermissions

`func (o *WorkflowDto) GetPermissions() WorkflowPermissionsDto`

GetPermissions returns the Permissions field if non-nil, zero value otherwise.

### GetPermissionsOk

`func (o *WorkflowDto) GetPermissionsOk() (*WorkflowPermissionsDto, bool)`

GetPermissionsOk returns a tuple with the Permissions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPermissions

`func (o *WorkflowDto) SetPermissions(v WorkflowPermissionsDto)`

SetPermissions sets Permissions field to given value.

### HasPermissions

`func (o *WorkflowDto) HasPermissions() bool`

HasPermissions returns a boolean if a field has been set.

### SetPermissionsNil

`func (o *WorkflowDto) SetPermissionsNil(b bool)`

 SetPermissionsNil sets the value for Permissions to be an explicit nil

### UnsetPermissions
`func (o *WorkflowDto) UnsetPermissions()`

UnsetPermissions ensures that no value is present for Permissions, not even an explicit nil
### GetRecovery

`func (o *WorkflowDto) GetRecovery() map[string]interface{}`

GetRecovery returns the Recovery field if non-nil, zero value otherwise.

### GetRecoveryOk

`func (o *WorkflowDto) GetRecoveryOk() (*map[string]interface{}, bool)`

GetRecoveryOk returns a tuple with the Recovery field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecovery

`func (o *WorkflowDto) SetRecovery(v map[string]interface{})`

SetRecovery sets Recovery field to given value.

### HasRecovery

`func (o *WorkflowDto) HasRecovery() bool`

HasRecovery returns a boolean if a field has been set.

### SetRecoveryNil

`func (o *WorkflowDto) SetRecoveryNil(b bool)`

 SetRecoveryNil sets the value for Recovery to be an explicit nil

### UnsetRecovery
`func (o *WorkflowDto) UnsetRecovery()`

UnsetRecovery ensures that no value is present for Recovery, not even an explicit nil
### GetProxy

`func (o *WorkflowDto) GetProxy() map[string]interface{}`

GetProxy returns the Proxy field if non-nil, zero value otherwise.

### GetProxyOk

`func (o *WorkflowDto) GetProxyOk() (*map[string]interface{}, bool)`

GetProxyOk returns a tuple with the Proxy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProxy

`func (o *WorkflowDto) SetProxy(v map[string]interface{})`

SetProxy sets Proxy field to given value.

### HasProxy

`func (o *WorkflowDto) HasProxy() bool`

HasProxy returns a boolean if a field has been set.

### SetProxyNil

`func (o *WorkflowDto) SetProxyNil(b bool)`

 SetProxyNil sets the value for Proxy to be an explicit nil

### UnsetProxy
`func (o *WorkflowDto) UnsetProxy()`

UnsetProxy ensures that no value is present for Proxy, not even an explicit nil
### GetMarketplaceLink

`func (o *WorkflowDto) GetMarketplaceLink() map[string]interface{}`

GetMarketplaceLink returns the MarketplaceLink field if non-nil, zero value otherwise.

### GetMarketplaceLinkOk

`func (o *WorkflowDto) GetMarketplaceLinkOk() (*map[string]interface{}, bool)`

GetMarketplaceLinkOk returns a tuple with the MarketplaceLink field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMarketplaceLink

`func (o *WorkflowDto) SetMarketplaceLink(v map[string]interface{})`

SetMarketplaceLink sets MarketplaceLink field to given value.

### HasMarketplaceLink

`func (o *WorkflowDto) HasMarketplaceLink() bool`

HasMarketplaceLink returns a boolean if a field has been set.

### SetMarketplaceLinkNil

`func (o *WorkflowDto) SetMarketplaceLinkNil(b bool)`

 SetMarketplaceLinkNil sets the value for MarketplaceLink to be an explicit nil

### UnsetMarketplaceLink
`func (o *WorkflowDto) UnsetMarketplaceLink()`

UnsetMarketplaceLink ensures that no value is present for MarketplaceLink, not even an explicit nil
### GetSourceTemplateId

`func (o *WorkflowDto) GetSourceTemplateId() string`

GetSourceTemplateId returns the SourceTemplateId field if non-nil, zero value otherwise.

### GetSourceTemplateIdOk

`func (o *WorkflowDto) GetSourceTemplateIdOk() (*string, bool)`

GetSourceTemplateIdOk returns a tuple with the SourceTemplateId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSourceTemplateId

`func (o *WorkflowDto) SetSourceTemplateId(v string)`

SetSourceTemplateId sets SourceTemplateId field to given value.

### HasSourceTemplateId

`func (o *WorkflowDto) HasSourceTemplateId() bool`

HasSourceTemplateId returns a boolean if a field has been set.

### SetSourceTemplateIdNil

`func (o *WorkflowDto) SetSourceTemplateIdNil(b bool)`

 SetSourceTemplateIdNil sets the value for SourceTemplateId to be an explicit nil

### UnsetSourceTemplateId
`func (o *WorkflowDto) UnsetSourceTemplateId()`

UnsetSourceTemplateId ensures that no value is present for SourceTemplateId, not even an explicit nil
### GetSourceTemplateVersion

`func (o *WorkflowDto) GetSourceTemplateVersion() string`

GetSourceTemplateVersion returns the SourceTemplateVersion field if non-nil, zero value otherwise.

### GetSourceTemplateVersionOk

`func (o *WorkflowDto) GetSourceTemplateVersionOk() (*string, bool)`

GetSourceTemplateVersionOk returns a tuple with the SourceTemplateVersion field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSourceTemplateVersion

`func (o *WorkflowDto) SetSourceTemplateVersion(v string)`

SetSourceTemplateVersion sets SourceTemplateVersion field to given value.

### HasSourceTemplateVersion

`func (o *WorkflowDto) HasSourceTemplateVersion() bool`

HasSourceTemplateVersion returns a boolean if a field has been set.

### SetSourceTemplateVersionNil

`func (o *WorkflowDto) SetSourceTemplateVersionNil(b bool)`

 SetSourceTemplateVersionNil sets the value for SourceTemplateVersion to be an explicit nil

### UnsetSourceTemplateVersion
`func (o *WorkflowDto) UnsetSourceTemplateVersion()`

UnsetSourceTemplateVersion ensures that no value is present for SourceTemplateVersion, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


