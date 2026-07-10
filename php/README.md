# OpenAPIClient-php

Public HTTP API for the Braidrun Workflow platform.

## Authentication

Every request to the Open Platform API and to authenticated webhook
triggers is authenticated with an **Open Platform API key**. The full
token has the shape:

```
dyk_<id>_<secret>
```

and is presented in one of three ways (in order of preference):

| Method  | Location                                            |
|---------|-----------------------------------------------------|
| Bearer  | `Authorization: Bearer dyk_<id>_<secret>`           |
| Header  | `X-API-Key: dyk_<id>_<secret>`                      |
| Query   | `?api_key=dyk_<id>_<secret>` (last resort only)     |

API keys are **scoped**. Each operation documents the scope it requires
(e.g. `WORKFLOW_EXECUTE`). A key that authenticates successfully but lacks
the required scope is rejected with `401`.

### Scopes

| Scope              | Grants                                           |
|--------------------|--------------------------------------------------|
| `WORKFLOW_READ`    | List / read workflow definitions                 |
| `WORKFLOW_EXECUTE` | Start a workflow execution                       |
| `EXECUTION_READ`   | Read execution status, history and results       |
| `EXECUTION_CANCEL` | Cancel a running execution                       |
| `ARTIFACT_READ`    | Read execution artifact metadata                 |
| `APPROVAL_RESPOND` | Read and decide `manual_approval` steps          |
| `WEBHOOK_TRIGGER`  | Invoke a workflow via a webhook trigger URL       |

The **webhook management** endpoints (`/api/webhooks/_*`, excluding the
trigger sub-paths) are part of the interactive product surface. They are
authenticated by the browser session (JWT) or an admin service-account
key, not by narrowly-scoped Open Platform keys. They are documented here
because they let you configure the webhook interface programmatically.

## Rate limiting

Authenticated endpoints may return `429 Too Many Requests` with
`Retry-After`, `X-RateLimit-Limit` and `X-RateLimit-Window` response
headers. Well-behaved clients should honour `Retry-After`.



## Installation & Usage

### Requirements

PHP 8.1 and later.

### Composer

To install the bindings via [Composer](https://getcomposer.org/), add the following to `composer.json`:

```json
{
  "repositories": [
    {
      "type": "vcs",
      "url": "https://github.com/GIT_USER_ID/GIT_REPO_ID.git"
    }
  ],
  "require": {
    "GIT_USER_ID/GIT_REPO_ID": "*@dev"
  }
}
```

Then run `composer install`

### Manual Installation

Download the files and include `autoload.php`:

```php
<?php
require_once('/path/to/OpenAPIClient-php/vendor/autoload.php');
```

## Getting Started

Please follow the [installation procedure](#installation--usage) and then run the following:

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');



// Configure API key authorization: ApiKeyHeader
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('X-API-Key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-API-Key', 'Bearer');

// Configure Bearer (dyk_<id>_<secret>) authorization: ApiKeyAuth
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');

// Configure API key authorization: ApiKeyQuery
$config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKey('api_key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = OpenAPI\Client\Configuration::getDefaultConfiguration()->setApiKeyPrefix('api_key', 'Bearer');


$apiInstance = new OpenAPI\Client\Api\ApprovalsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$approval_id = 'approval_id_example'; // string | The approval id.
$approval_decision_request = new \OpenAPI\Client\Model\ApprovalDecisionRequest(); // \OpenAPI\Client\Model\ApprovalDecisionRequest

try {
    $result = $apiInstance->approveApproval($approval_id, $approval_decision_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ApprovalsApi->approveApproval: ', $e->getMessage(), PHP_EOL;
}

```

## API Endpoints

All URIs are relative to *https://braidrun.com*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*ApprovalsApi* | [**approveApproval**](docs/Api/ApprovalsApi.md#approveapproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval
*ApprovalsApi* | [**getApproval**](docs/Api/ApprovalsApi.md#getapproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval
*ApprovalsApi* | [**listApprovals**](docs/Api/ApprovalsApi.md#listapprovals) | **GET** /api/v1/approvals | List approvals
*ApprovalsApi* | [**listExecutionApprovals**](docs/Api/ApprovalsApi.md#listexecutionapprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution
*ApprovalsApi* | [**rejectApproval**](docs/Api/ApprovalsApi.md#rejectapproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval
*ArtifactsApi* | [**getExecutionArtifact**](docs/Api/ArtifactsApi.md#getexecutionartifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact&#39;s metadata
*ArtifactsApi* | [**listExecutionArtifacts**](docs/Api/ArtifactsApi.md#listexecutionartifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution
*ExecutionsApi* | [**cancelExecution**](docs/Api/ExecutionsApi.md#cancelexecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution
*ExecutionsApi* | [**getExecution**](docs/Api/ExecutionsApi.md#getexecution) | **GET** /api/v1/executions/{id} | Get execution status
*ExecutionsApi* | [**getExecutionResult**](docs/Api/ExecutionsApi.md#getexecutionresult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution
*ExecutionsApi* | [**listExecutions**](docs/Api/ExecutionsApi.md#listexecutions) | **GET** /api/v1/executions | List executions
*WebhookManagementApi* | [**createWebhook**](docs/Api/WebhookManagementApi.md#createwebhook) | **POST** /api/webhooks | Create a webhook
*WebhookManagementApi* | [**deleteWebhook**](docs/Api/WebhookManagementApi.md#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
*WebhookManagementApi* | [**getWebhook**](docs/Api/WebhookManagementApi.md#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
*WebhookManagementApi* | [**getWebhookStats**](docs/Api/WebhookManagementApi.md#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
*WebhookManagementApi* | [**listWebhooks**](docs/Api/WebhookManagementApi.md#listwebhooks) | **GET** /api/webhooks | List the caller&#39;s webhooks
*WebhookManagementApi* | [**listWorkflowWebhooks**](docs/Api/WebhookManagementApi.md#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow&#39;s webhooks
*WebhookManagementApi* | [**updateWebhook**](docs/Api/WebhookManagementApi.md#updatewebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook
*WebhookTriggersApi* | [**respondToApprovalViaLink**](docs/Api/WebhookTriggersApi.md#respondtoapprovalvialink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
*WebhookTriggersApi* | [**respondToApprovalViaWebhook**](docs/Api/WebhookTriggersApi.md#respondtoapprovalviawebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook
*WebhookTriggersApi* | [**triggerWebhook**](docs/Api/WebhookTriggersApi.md#triggerwebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
*WebhookTriggersApi* | [**triggerWebhookLegacy**](docs/Api/WebhookTriggersApi.md#triggerwebhooklegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)
*WorkflowsApi* | [**executeWorkflow**](docs/Api/WorkflowsApi.md#executeworkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution
*WorkflowsApi* | [**getWorkflow**](docs/Api/WorkflowsApi.md#getworkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition
*WorkflowsApi* | [**listWorkflows**](docs/Api/WorkflowsApi.md#listworkflows) | **GET** /api/v1/workflows | List the caller&#39;s workflows

## Models

- [AgentEventDto](docs/Model/AgentEventDto.md)
- [ApprovalDecisionRequest](docs/Model/ApprovalDecisionRequest.md)
- [ApprovalListResponse](docs/Model/ApprovalListResponse.md)
- [ApprovalRecord](docs/Model/ApprovalRecord.md)
- [ApprovalReviewableGroup](docs/Model/ApprovalReviewableGroup.md)
- [ApprovalStatusEnum](docs/Model/ApprovalStatusEnum.md)
- [ApprovalWebhookRequest](docs/Model/ApprovalWebhookRequest.md)
- [ApprovalWebhookResult](docs/Model/ApprovalWebhookResult.md)
- [ArtifactDto](docs/Model/ArtifactDto.md)
- [ArtifactListEnvelope](docs/Model/ArtifactListEnvelope.md)
- [CancelExecutionResponse](docs/Model/CancelExecutionResponse.md)
- [CreateWebhookRequest](docs/Model/CreateWebhookRequest.md)
- [ErrorResponse](docs/Model/ErrorResponse.md)
- [ExecuteWorkflowRequest](docs/Model/ExecuteWorkflowRequest.md)
- [ExecutionExternalMessageSummaryDto](docs/Model/ExecutionExternalMessageSummaryDto.md)
- [ExecutionResponse](docs/Model/ExecutionResponse.md)
- [ExecutionResult](docs/Model/ExecutionResult.md)
- [ExecutionStatus](docs/Model/ExecutionStatus.md)
- [ExecutionStatusEnum](docs/Model/ExecutionStatusEnum.md)
- [ListWebhooks200Response](docs/Model/ListWebhooks200Response.md)
- [ListWorkflows200Response](docs/Model/ListWorkflows200Response.md)
- [ModelRegionRestrictedError](docs/Model/ModelRegionRestrictedError.md)
- [ModuleInputSpecDto](docs/Model/ModuleInputSpecDto.md)
- [ModuleOutputSpecDto](docs/Model/ModuleOutputSpecDto.md)
- [ModuleUsageExampleDto](docs/Model/ModuleUsageExampleDto.md)
- [PaginatedExecutions](docs/Model/PaginatedExecutions.md)
- [PaginatedWebhooks](docs/Model/PaginatedWebhooks.md)
- [PaginatedWorkflows](docs/Model/PaginatedWorkflows.md)
- [RateLimitError](docs/Model/RateLimitError.md)
- [ReviewableActionColumnDto](docs/Model/ReviewableActionColumnDto.md)
- [StepResult](docs/Model/StepResult.md)
- [UpdateWebhookRequest](docs/Model/UpdateWebhookRequest.md)
- [WebhookRegistration](docs/Model/WebhookRegistration.md)
- [WebhookStatsBreakdownItem](docs/Model/WebhookStatsBreakdownItem.md)
- [WebhookStatsPoint](docs/Model/WebhookStatsPoint.md)
- [WebhookStatsRecentEvent](docs/Model/WebhookStatsRecentEvent.md)
- [WebhookStatsResponse](docs/Model/WebhookStatsResponse.md)
- [WebhookTriggerResponse](docs/Model/WebhookTriggerResponse.md)
- [WorkflowDto](docs/Model/WorkflowDto.md)
- [WorkflowListEnvelope](docs/Model/WorkflowListEnvelope.md)
- [WorkflowModuleContractDto](docs/Model/WorkflowModuleContractDto.md)
- [WorkflowPermissionsDto](docs/Model/WorkflowPermissionsDto.md)

## Authorization

Authentication schemes defined for the API:
### ApiKeyAuth

- **Type**: Bearer authentication (dyk_<id>_<secret>)

### ApiKeyHeader

- **Type**: API key
- **API key parameter name**: X-API-Key
- **Location**: HTTP header


### ApiKeyQuery

- **Type**: API key
- **API key parameter name**: api_key
- **Location**: URL query string


### WebhookSignature

- **Type**: API key
- **API key parameter name**: X-Webhook-Signature
- **Location**: HTTP header


### SessionAuth

- **Type**: Bearer authentication

## Tests

To run the tests, use:

```bash
composer install
vendor/bin/phpunit
```

## Author

support@braidrun.com

## About this package

This PHP package is automatically generated by the [OpenAPI Generator](https://openapi-generator.tech) project:

- API version: `1.0.0`
    - Generator version: `7.23.0`
- Build package: `org.openapitools.codegen.languages.PhpClientCodegen`
