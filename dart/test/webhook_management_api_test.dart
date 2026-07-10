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


/// tests for WebhookManagementApi
void main() {
  // final instance = WebhookManagementApi();

  group('tests for WebhookManagementApi', () {
    // Create a webhook
    //
    // Creates a webhook registration bound to a workflow. Prefer binding the webhook to an API key (`apiKeyId`) over the legacy HMAC `secretKey`.  May be rejected by plan/quota feature gates (`402`/`403`). 
    //
    //Future<WebhookRegistration> createWebhook(CreateWebhookRequest createWebhookRequest) async
    test('test createWebhook', () async {
      // TODO
    });

    // Delete a webhook
    //
    //Future deleteWebhook(String webhookId) async
    test('test deleteWebhook', () async {
      // TODO
    });

    // Get a webhook by id
    //
    //Future<WebhookRegistration> getWebhook(String webhookId) async
    test('test getWebhook', () async {
      // TODO
    });

    // Get delivery statistics for a webhook
    //
    // Returns time-bucketed delivery statistics (success/failure counts, latency percentiles, breakdowns) for a single webhook. 
    //
    //Future<WebhookStatsResponse> getWebhookStats(String webhookId, { String range, String granularity }) async
    test('test getWebhookStats', () async {
      // TODO
    });

    // List the caller's webhooks
    //
    // Lists every webhook registration owned by the caller.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 
    //
    //Future<ListWebhooks200Response> listWebhooks({ int page, int size }) async
    test('test listWebhooks', () async {
      // TODO
    });

    // List a workflow's webhooks
    //
    // Lists the webhooks registered against a single workflow.  * Without `page`/`size` the response is a bare array of webhooks. * With `page`/`size` the response is a page envelope. 
    //
    //Future<ListWebhooks200Response> listWorkflowWebhooks(String workflowId, { int page, int size }) async
    test('test listWorkflowWebhooks', () async {
      // TODO
    });

    // Update a webhook
    //
    // Updates a webhook. Only the fields present in the request body are changed. Set `clearApiKeyId: true` to detach a bound API key and fall back to legacy HMAC auth. 
    //
    //Future<WebhookRegistration> updateWebhook(String webhookId, UpdateWebhookRequest updateWebhookRequest) async
    test('test updateWebhook', () async {
      // TODO
    });

  });
}
