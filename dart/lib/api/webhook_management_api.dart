//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class WebhookManagementApi {
  WebhookManagementApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Create a webhook
  ///
  /// Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateWebhookRequest] createWebhookRequest (required):
  Future<Response> createWebhookWithHttpInfo(CreateWebhookRequest createWebhookRequest, { Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks';

    // ignore: prefer_final_locals
    Object? postBody = createWebhookRequest;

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

  /// Create a webhook
  ///
  /// Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 
  ///
  /// Parameters:
  ///
  /// * [CreateWebhookRequest] createWebhookRequest (required):
  Future<WebhookRegistration?> createWebhook(CreateWebhookRequest createWebhookRequest, { Future<void>? abortTrigger, }) async {
    final response = await createWebhookWithHttpInfo(createWebhookRequest, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebhookRegistration',) as WebhookRegistration;
    
    }
    return null;
  }

  /// Delete a webhook
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  Future<Response> deleteWebhookWithHttpInfo(String webhookId, { Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks/{webhookId}'
      .replaceAll('{webhookId}', webhookId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
      abortTrigger: abortTrigger,
    );
  }

  /// Delete a webhook
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  Future<void> deleteWebhook(String webhookId, { Future<void>? abortTrigger, }) async {
    final response = await deleteWebhookWithHttpInfo(webhookId, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get a webhook by id
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  Future<Response> getWebhookWithHttpInfo(String webhookId, { Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks/{webhookId}'
      .replaceAll('{webhookId}', webhookId);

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

  /// Get a webhook by id
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  Future<WebhookRegistration?> getWebhook(String webhookId, { Future<void>? abortTrigger, }) async {
    final response = await getWebhookWithHttpInfo(webhookId, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebhookRegistration',) as WebhookRegistration;
    
    }
    return null;
  }

  /// Get delivery statistics for a webhook
  ///
  /// Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [String] range:
  ///   Time window to report over. Defaults to `7d`.
  ///
  /// * [String] granularity:
  ///   Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise. 
  Future<Response> getWebhookStatsWithHttpInfo(String webhookId, { String? range, String? granularity, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks/{webhookId}/stats'
      .replaceAll('{webhookId}', webhookId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (range != null) {
      queryParams.addAll(_queryParams('', 'range', range));
    }
    if (granularity != null) {
      queryParams.addAll(_queryParams('', 'granularity', granularity));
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

  /// Get delivery statistics for a webhook
  ///
  /// Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [String] range:
  ///   Time window to report over. Defaults to `7d`.
  ///
  /// * [String] granularity:
  ///   Bucket size. Defaults to `hour` for the `24h` range and `day` otherwise. 
  Future<WebhookStatsResponse?> getWebhookStats(String webhookId, { String? range, String? granularity, Future<void>? abortTrigger, }) async {
    final response = await getWebhookStatsWithHttpInfo(webhookId, range: range, granularity: granularity, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebhookStatsResponse',) as WebhookStatsResponse;
    
    }
    return null;
  }

  /// List the caller's webhooks
  ///
  /// Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 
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
  Future<Response> listWebhooksWithHttpInfo({ int? page, int? size, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks';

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

  /// List the caller's webhooks
  ///
  /// Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<ListWebhooks200Response?> listWebhooks({ int? page, int? size, Future<void>? abortTrigger, }) async {
    final response = await listWebhooksWithHttpInfo(page: page, size: size, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ListWebhooks200Response',) as ListWebhooks200Response;
    
    }
    return null;
  }

  /// List a workflow's webhooks
  ///
  /// Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] workflowId (required):
  ///   The workflow id.
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<Response> listWorkflowWebhooksWithHttpInfo(String workflowId, { int? page, int? size, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks/workflows/{workflowId}'
      .replaceAll('{workflowId}', workflowId);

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

  /// List a workflow's webhooks
  ///
  /// Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 
  ///
  /// Parameters:
  ///
  /// * [String] workflowId (required):
  ///   The workflow id.
  ///
  /// * [int] page:
  ///   1-based page number. Omit for the un-paginated response.
  ///
  /// * [int] size:
  ///   Page size. Omit for the un-paginated response.
  Future<ListWebhooks200Response?> listWorkflowWebhooks(String workflowId, { int? page, int? size, Future<void>? abortTrigger, }) async {
    final response = await listWorkflowWebhooksWithHttpInfo(workflowId, page: page, size: size, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ListWebhooks200Response',) as ListWebhooks200Response;
    
    }
    return null;
  }

  /// Update a webhook
  ///
  /// Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [UpdateWebhookRequest] updateWebhookRequest (required):
  Future<Response> updateWebhookWithHttpInfo(String webhookId, UpdateWebhookRequest updateWebhookRequest, { Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks/{webhookId}'
      .replaceAll('{webhookId}', webhookId);

    // ignore: prefer_final_locals
    Object? postBody = updateWebhookRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
      abortTrigger: abortTrigger,
    );
  }

  /// Update a webhook
  ///
  /// Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [UpdateWebhookRequest] updateWebhookRequest (required):
  Future<WebhookRegistration?> updateWebhook(String webhookId, UpdateWebhookRequest updateWebhookRequest, { Future<void>? abortTrigger, }) async {
    final response = await updateWebhookWithHttpInfo(webhookId, updateWebhookRequest, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebhookRegistration',) as WebhookRegistration;
    
    }
    return null;
  }
}
