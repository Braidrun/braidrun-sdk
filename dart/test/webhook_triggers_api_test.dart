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


/// tests for WebhookTriggersApi
void main() {
  // final instance = WebhookTriggersApi();

  group('tests for WebhookTriggersApi', () {
    // Approve or reject an approval via a one-click link (returns HTML)
    //
    // A GET-friendly, two-step variant of the approval webhook intended for one-click links in email / Slack / Telegram messages. **This endpoint returns an HTML page, not JSON**, and is therefore of limited use to a generated SDK — it is documented for completeness.  * A first GET without `?confirm=1` renders a confirmation page and   performs no action (so link-preview bots cannot decide on the user's   behalf). * A GET with `?confirm=1` records the decision.  The API key (scope `APPROVAL_RESPOND`) is supplied via bearer header, `X-API-Key`, or the `api_key` query parameter. 
    //
    //Future<String> respondToApprovalViaLink(String approvalId, String decision, { String confirm, String comment }) async
    test('test respondToApprovalViaLink', () async {
      // TODO
    });

    // Approve or reject an approval via webhook
    //
    // Records an approval decision on behalf of the API key's owner. The key must carry the `APPROVAL_RESPOND` scope, and its owner must be an authorized approver for the referenced approval.  The request body is capped at 64 KB. 
    //
    //Future<ApprovalWebhookResult> respondToApprovalViaWebhook(ApprovalWebhookRequest approvalWebhookRequest) async
    test('test respondToApprovalViaWebhook', () async {
      // TODO
    });

    // Trigger a workflow via its webhook
    //
    // Starts an execution of the workflow bound to this webhook. This is the canonical public trigger URL.  **Authentication is per-webhook** and depends on how the webhook was configured:  * If the webhook is bound to an API key (`apiKeyId`), send that key as   a bearer token. The key must carry the `WEBHOOK_TRIGGER` scope. * If the webhook uses a legacy HMAC secret (`secretKey`), send the   hex HMAC-SHA256 of the raw request body in the `X-Webhook-Signature`   header. * If the webhook has neither configured, the trigger is unauthenticated.  The request body is an arbitrary JSON object; the webhook's `variableMapping` decides how its fields become workflow inputs. The payload is capped at 1 MB. 
    //
    //Future<WebhookTriggerResponse> triggerWebhook(String webhookId, { Map<String, Object> requestBody }) async
    test('test triggerWebhook', () async {
      // TODO
    });

    // Trigger a workflow via its webhook (legacy URL)
    //
    // Legacy trigger URL, functionally identical to `POST /api/webhooks/{webhookId}/trigger`. Retained for existing deployments that stored only the webhook id. 
    //
    //Future<WebhookTriggerResponse> triggerWebhookLegacy(String webhookId, { Map<String, Object> requestBody }) async
    test('test triggerWebhookLegacy', () async {
      // TODO
    });

  });
}
