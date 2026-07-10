# WorkflowDto

A workflow definition. The top-level, integration-relevant fields are typed here; the deeply-nested authoring structures (`agents`, `workflow` steps, and the various config blocks) are represented as opaque JSON objects because they are internal to the workflow editor and not part of the stable API contract. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** |  | 
**name** | **str** |  | 
**version** | **str** |  | 
**description** | **str** |  | 
**owner_id** | **str** |  | [optional] 
**variables** | **Dict[str, str]** | A map of string keys to string values. | [optional] 
**variable_types** | **Dict[str, str]** | A map of string keys to string values. | [optional] 
**variable_tags** | **Dict[str, str]** | A map of string keys to string values. | [optional] 
**agents** | **Dict[str, object]** | Agent definitions keyed by agent name (opaque authoring structure). | [optional] 
**workflow** | **List[Dict[str, object]]** | Ordered workflow steps (opaque authoring structure). | [optional] 
**error_handling** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**timeout** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**directory_isolation** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**concurrency** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**knowledge_base** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**global_agent** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**code_preamble** | **Dict[str, object]** | Per-language code preamble config (opaque authoring structure). | [optional] 
**created_at** | **int** | Creation time (epoch ms). | [optional] 
**updated_at** | **int** | Last update time (epoch ms). | [optional] 
**tags** | **List[str]** |  | [optional] 
**category** | **str** |  | [optional] 
**folder_path** | **str** | UI folder path. Empty/null means root. | [optional] 
**module** | [**WorkflowModuleContractDto**](WorkflowModuleContractDto.md) |  | [optional] 
**permissions** | [**WorkflowPermissionsDto**](WorkflowPermissionsDto.md) |  | [optional] 
**recovery** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**proxy** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**marketplace_link** | **Dict[str, object]** | An arbitrary JSON object. | [optional] 
**source_template_id** | **str** |  | [optional] 
**source_template_version** | **str** |  | [optional] 

## Example

```python
from braidrun_sdk.models.workflow_dto import WorkflowDto

# TODO update the JSON string below
json = "{}"
# create an instance of WorkflowDto from a JSON string
workflow_dto_instance = WorkflowDto.from_json(json)
# print the JSON string representation of the object
print(WorkflowDto.to_json())

# convert the object into a dict
workflow_dto_dict = workflow_dto_instance.to_dict()
# create an instance of WorkflowDto from a dict
workflow_dto_from_dict = WorkflowDto.from_dict(workflow_dto_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


