//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ApprovalsApi {
  ApprovalsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Approve an approval
  ///
  /// Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  ///
  /// * [ApprovalDecisionRequest] approvalDecisionRequest:
  Future<Response> approveApprovalWithHttpInfo(String approvalId, { ApprovalDecisionRequest? approvalDecisionRequest, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/approvals/{approvalId}/approve'
      .replaceAll('{approvalId}', approvalId);

    // ignore: prefer_final_locals
    Object? postBody = approvalDecisionRequest;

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

  /// Approve an approval
  ///
  /// Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  ///
  /// * [ApprovalDecisionRequest] approvalDecisionRequest:
  Future<ApprovalRecord?> approveApproval(String approvalId, { ApprovalDecisionRequest? approvalDecisionRequest, Future<void>? abortTrigger, }) async {
    final response = await approveApprovalWithHttpInfo(approvalId, approvalDecisionRequest: approvalDecisionRequest, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApprovalRecord',) as ApprovalRecord;
    
    }
    return null;
  }

  /// Get a single approval
  ///
  /// Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  Future<Response> getApprovalWithHttpInfo(String approvalId, { Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/approvals/{approvalId}'
      .replaceAll('{approvalId}', approvalId);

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

  /// Get a single approval
  ///
  /// Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  Future<ApprovalRecord?> getApproval(String approvalId, { Future<void>? abortTrigger, }) async {
    final response = await getApprovalWithHttpInfo(approvalId, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApprovalRecord',) as ApprovalRecord;
    
    }
    return null;
  }

  /// List approvals
  ///
  /// Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [ApprovalStatusEnum] status:
  ///   Filter by approval status (e.g. `PENDING`).
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<Response> listApprovalsWithHttpInfo({ ApprovalStatusEnum? status, int? page, int? size, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/approvals';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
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

  /// List approvals
  ///
  /// Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Parameters:
  ///
  /// * [ApprovalStatusEnum] status:
  ///   Filter by approval status (e.g. `PENDING`).
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<ApprovalListResponse?> listApprovals({ ApprovalStatusEnum? status, int? page, int? size, Future<void>? abortTrigger, }) async {
    final response = await listApprovalsWithHttpInfo(status: status, page: page, size: size, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApprovalListResponse',) as ApprovalListResponse;
    
    }
    return null;
  }

  /// List approvals for one execution
  ///
  /// Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] executionId (required):
  ///   The execution whose approvals should be listed.
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<Response> listExecutionApprovalsWithHttpInfo(String executionId, { int? page, int? size, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/approvals/execution/{executionId}'
      .replaceAll('{executionId}', executionId);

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

  /// List approvals for one execution
  ///
  /// Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Parameters:
  ///
  /// * [String] executionId (required):
  ///   The execution whose approvals should be listed.
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<ApprovalListResponse?> listExecutionApprovals(String executionId, { int? page, int? size, Future<void>? abortTrigger, }) async {
    final response = await listExecutionApprovalsWithHttpInfo(executionId, page: page, size: size, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApprovalListResponse',) as ApprovalListResponse;
    
    }
    return null;
  }

  /// Reject an approval
  ///
  /// Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  ///
  /// * [ApprovalDecisionRequest] approvalDecisionRequest:
  Future<Response> rejectApprovalWithHttpInfo(String approvalId, { ApprovalDecisionRequest? approvalDecisionRequest, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/approvals/{approvalId}/reject'
      .replaceAll('{approvalId}', approvalId);

    // ignore: prefer_final_locals
    Object? postBody = approvalDecisionRequest;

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

  /// Reject an approval
  ///
  /// Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  ///
  /// * [ApprovalDecisionRequest] approvalDecisionRequest:
  Future<ApprovalRecord?> rejectApproval(String approvalId, { ApprovalDecisionRequest? approvalDecisionRequest, Future<void>? abortTrigger, }) async {
    final response = await rejectApprovalWithHttpInfo(approvalId, approvalDecisionRequest: approvalDecisionRequest, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApprovalRecord',) as ApprovalRecord;
    
    }
    return null;
  }
}
