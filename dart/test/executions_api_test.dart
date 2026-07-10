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


/// tests for ExecutionsApi
void main() {
  // final instance = ExecutionsApi();

  group('tests for ExecutionsApi', () {
    // Cancel a running execution
    //
    // Requests cancellation of a running execution. Returns `404` if the execution does not exist or is already in a state that cannot be cancelled.  **Required scope:** `EXECUTION_CANCEL`. 
    //
    //Future<CancelExecutionResponse> cancelExecution(String id) async
    test('test cancelExecution', () async {
      // TODO
    });

    // Get execution status
    //
    // Returns the current status of an execution, including per-step progress.  **Required scope:** `EXECUTION_READ`. 
    //
    //Future<ExecutionStatus> getExecution(String id) async
    test('test getExecution', () async {
      // TODO
    });

    // Get the final result of an execution
    //
    // Returns the execution's step results and terminal status. Available once the execution has produced results (typically after it reaches a terminal state).  **Required scope:** `EXECUTION_READ`. 
    //
    //Future<ExecutionResult> getExecutionResult(String id) async
    test('test getExecutionResult', () async {
      // TODO
    });

    // List executions
    //
    // Returns a page of executions owned by / accessible to the API key's owner, most recent first.  **Required scope:** `EXECUTION_READ`. 
    //
    //Future<PaginatedExecutions> listExecutions({ int page, int size, String workflowId, ExecutionStatusEnum status }) async
    test('test listExecutions', () async {
      // TODO
    });

  });
}
