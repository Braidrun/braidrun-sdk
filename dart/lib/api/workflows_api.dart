//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class WorkflowsApi {
  WorkflowsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Start a workflow execution
  ///
  /// Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   The workflow id.
  ///
  /// * [ExecuteWorkflowRequest] executeWorkflowRequest:
  Future<Response> executeWorkflowWithHttpInfo(String id, { ExecuteWorkflowRequest? executeWorkflowRequest, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workflows/{id}/executions'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = executeWorkflowRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
      abortTrigger: abortTrigger,
    );
  }

  /// Start a workflow execution
  ///
  /// Starts a new asynchronous execution of the workflow. The response is returned immediately (`202 Accepted`) with an execution id; poll `GET /api/v1/executions/{id}` for progress.  **Required scope:** `WORKFLOW_EXECUTE`. 
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   The workflow id.
  ///
  /// * [ExecuteWorkflowRequest] executeWorkflowRequest:
  Future<ExecutionResponse?> executeWorkflow(String id, { ExecuteWorkflowRequest? executeWorkflowRequest, Future<void>? abortTrigger, }) async {
    final response = await executeWorkflowWithHttpInfo(id, executeWorkflowRequest: executeWorkflowRequest, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ExecutionResponse',) as ExecutionResponse;
    
    }
    return null;
  }

  /// Get a single workflow definition
  ///
  /// Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   The workflow id.
  Future<Response> getWorkflowWithHttpInfo(String id, { Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workflows/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
      abortTrigger: abortTrigger,
    );
  }

  /// Get a single workflow definition
  ///
  /// Returns the full workflow definition, including its module contract (declared inputs/outputs) when the workflow is published as a module.  **Required scope:** `WORKFLOW_READ`. 
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   The workflow id.
  Future<WorkflowDto?> getWorkflow(String id, { Future<void>? abortTrigger, }) async {
    final response = await getWorkflowWithHttpInfo(id, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WorkflowDto',) as WorkflowDto;
    
    }
    return null;
  }

  /// List the caller's workflows
  ///
  /// Returns every workflow visible to the API key's owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<Response> listWorkflowsWithHttpInfo({ int? page, int? size, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/workflows';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (size != null) {
      queryParams.addAll(_queryParams('', 'size', size));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
      abortTrigger: abortTrigger,
    );
  }

  /// List the caller's workflows
  ///
  /// Returns every workflow visible to the API key's owner.  * Without `page`/`size` the response is a `WorkflowListEnvelope`   (`{ workflows, total }`). * With `page` and/or `size` the response is a page envelope   (`{ items, total, page, size }`).  **Required scope:** `WORKFLOW_READ`. 
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<ListWorkflows200Response?> listWorkflows({ int? page, int? size, Future<void>? abortTrigger, }) async {
    final response = await listWorkflowsWithHttpInfo(page: page, size: size, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ListWorkflows200Response',) as ListWorkflows200Response;
    
    }
    return null;
  }
}
