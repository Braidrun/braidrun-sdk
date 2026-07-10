//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class WebhookTriggersApi {
  WebhookTriggersApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Approve or reject an approval via a one-click link (returns HTML)
  ///
  /// A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  ///
  /// * [String] decision (required):
  ///   The decision to record.
  ///
  /// * [String] confirm:
  ///   Set to `1` to actually record the decision.
  ///
  /// * [String] comment:
  ///   Optional comment to attach to the decision.
  Future<Response> respondToApprovalViaLinkWithHttpInfo(String approvalId, String decision, { String? confirm, String? comment, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhook-trigger/approval/{approvalId}/{decision}'
      .replaceAll('{approvalId}', approvalId)
      .replaceAll('{decision}', decision);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (confirm != null) {
      queryParams.addAll(_queryParams('', 'confirm', confirm));
    }
    if (comment != null) {
      queryParams.addAll(_queryParams('', 'comment', comment));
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

  /// Approve or reject an approval via a one-click link (returns HTML)
  ///
  /// A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter. 
  ///
  /// Parameters:
  ///
  /// * [String] approvalId (required):
  ///   The approval id.
  ///
  /// * [String] decision (required):
  ///   The decision to record.
  ///
  /// * [String] confirm:
  ///   Set to `1` to actually record the decision.
  ///
  /// * [String] comment:
  ///   Optional comment to attach to the decision.
  Future<String?> respondToApprovalViaLink(String approvalId, String decision, { String? confirm, String? comment, Future<void>? abortTrigger, }) async {
    final response = await respondToApprovalViaLinkWithHttpInfo(approvalId, decision, confirm: confirm, comment: comment, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }

  /// Approve or reject an approval via webhook
  ///
  /// Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [ApprovalWebhookRequest] approvalWebhookRequest (required):
  Future<Response> respondToApprovalViaWebhookWithHttpInfo(ApprovalWebhookRequest approvalWebhookRequest, { Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhook-trigger/approval';

    // ignore: prefer_final_locals
    Object? postBody = approvalWebhookRequest;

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

  /// Approve or reject an approval via webhook
  ///
  /// Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 
  ///
  /// Parameters:
  ///
  /// * [ApprovalWebhookRequest] approvalWebhookRequest (required):
  Future<ApprovalWebhookResult?> respondToApprovalViaWebhook(ApprovalWebhookRequest approvalWebhookRequest, { Future<void>? abortTrigger, }) async {
    final response = await respondToApprovalViaWebhookWithHttpInfo(approvalWebhookRequest, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApprovalWebhookResult',) as ApprovalWebhookResult;
    
    }
    return null;
  }

  /// Trigger a workflow via its webhook
  ///
  /// Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [Map<String, Object>] requestBody:
  Future<Response> triggerWebhookWithHttpInfo(String webhookId, { Map<String, Object>? requestBody, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhooks/{webhookId}/trigger'
      .replaceAll('{webhookId}', webhookId);

    // ignore: prefer_final_locals
    Object? postBody = requestBody;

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

  /// Trigger a workflow via its webhook
  ///
  /// Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB. 
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [Map<String, Object>] requestBody:
  Future<WebhookTriggerResponse?> triggerWebhook(String webhookId, { Map<String, Object>? requestBody, Future<void>? abortTrigger, }) async {
    final response = await triggerWebhookWithHttpInfo(webhookId, requestBody: requestBody, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebhookTriggerResponse',) as WebhookTriggerResponse;
    
    }
    return null;
  }

  /// Trigger a workflow via its webhook (legacy URL)
  ///
  /// Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id. 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [Map<String, Object>] requestBody:
  Future<Response> triggerWebhookLegacyWithHttpInfo(String webhookId, { Map<String, Object>? requestBody, Future<void>? abortTrigger, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/webhook-trigger/{webhookId}'
      .replaceAll('{webhookId}', webhookId);

    // ignore: prefer_final_locals
    Object? postBody = requestBody;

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

  /// Trigger a workflow via its webhook (legacy URL)
  ///
  /// Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id. 
  ///
  /// Parameters:
  ///
  /// * [String] webhookId (required):
  ///   The webhook id.
  ///
  /// * [Map<String, Object>] requestBody:
  Future<WebhookTriggerResponse?> triggerWebhookLegacy(String webhookId, { Map<String, Object>? requestBody, Future<void>? abortTrigger, }) async {
    final response = await triggerWebhookLegacyWithHttpInfo(webhookId, requestBody: requestBody, abortTrigger: abortTrigger,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebhookTriggerResponse',) as WebhookTriggerResponse;
    
    }
    return null;
  }
}
