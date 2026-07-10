//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

import 'package:braidrun_sdk/api.dart';
import 'package:test/test.dart';


/// tests for WorkflowsApi
void main() {
  // final instance = WorkflowsApi();

  group('tests for WorkflowsApi', () {
    // Start a workflow execution
    //
    // Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`. 
    //
    //Future<ExecutionResponse> executeWorkflow(String id, { ExecuteWorkflowRequest executeWorkflowRequest }) async
    test('test executeWorkflow', () async {
      // TODO
    });

    // Get a single workflow definition
    //
    // Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`. 
    //
    //Future<WorkflowDto> getWorkflow(String id) async
    test('test getWorkflow', () async {
      // TODO
    });

    // List the caller's workflows
    //
    // Returns every workflow visible to the API key's owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`. 
    //
    //Future<ListWorkflows200Response> listWorkflows({ int page, int size }) async
    test('test listWorkflows', () async {
      // TODO
    });

  });
}
