# braidrun_sdk.model.WorkflowDto

## Load the model package
```dart
import 'package:braidrun_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**version** | **String** |  | 
**description** | **String** |  | 
**ownerId** | **String** |  | [optional] 
**variables** | **Map<String, String>** | A map of string keys to string values. | [optional] [default to const {}]
**variableTypes** | **Map<String, String>** | A map of string keys to string values. | [optional] [default to const {}]
**variableTags** | **Map<String, String>** | A map of string keys to string values. | [optional] [default to const {}]
**agents** | **Map<String, Object>** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] [default to const {}]
**workflow** | [**List<Map<String, Object>>**](Map.md) | Ordered workflow steps (opaque authoring structure). | [optional] [default to const []]
**errorHandling** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**timeout** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**directoryIsolation** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**concurrency** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**knowledgeBase** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**globalAgent** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**codePreamble** | **Map<String, Object>** | Per-language code preamble config (opaque authoring structure). | [optional] [default to const {}]
**createdAt** | **int** | Creation time (epoch ms). | [optional] 
**updatedAt** | **int** | Last update time (epoch ms). | [optional] 
**tags** | **List<String>** |  | [optional] [default to const []]
**category** | **String** |  | [optional] 
**folderPath** | **String** | UI folder path. Empty/null means root. | [optional] 
**module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] 
**permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] 
**recovery** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**proxy** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**marketplaceLink** | **Map<String, Object>** | An arbitrary JSON object. | [optional] 
**sourceTemplateId** | **String** |  | [optional] 
**sourceTemplateVersion** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


