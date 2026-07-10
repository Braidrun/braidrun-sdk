# braidrun-sdk@1.0.0

A TypeScript SDK client for the braidrun.com API.

## Usage

First, install the SDK from npm.

```bash
npm install braidrun-sdk --save
```

Next, try it out.


```ts
import {
  Configuration,
  ApprovalsApi,
} from 'braidrun-sdk';
import type { ApproveApprovalRequest } from 'braidrun-sdk';

async function example() {
  console.log("🚀 Testing braidrun-sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: ApiKeyHeader
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: ApiKeyAuth
    accessToken: "YOUR BEARER TOKEN",
    // To configure API key authorization: ApiKeyQuery
    apiKey: "YOUR API KEY",
  });
  const api = new ApprovalsApi(config);

  const body = {
    // string | The approval id.
    approvalId: approvalId_example,
    // ApprovalDecisionRequest (optional)
    approvalDecisionRequest: ...,
  } satisfies ApproveApprovalRequest;

  try {
    const data = await api.approveApproval(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```


## Documentation

### API Endpoints

All URIs are relative to *https://braidrun.com*

| Class | Method | HTTP request | Description
| ----- | ------ | ------------ | -------------
*ApprovalsApi* | [**approveApproval**](docs/ApprovalsApi.md#approveapproval) | **POST** /api/v1/approvals/{approvalId}/approve | Approve an approval
*ApprovalsApi* | [**getApproval**](docs/ApprovalsApi.md#getapproval) | **GET** /api/v1/approvals/{approvalId} | Get a single approval
*ApprovalsApi* | [**listApprovals**](docs/ApprovalsApi.md#listapprovals) | **GET** /api/v1/approvals | List approvals
*ApprovalsApi* | [**listExecutionApprovals**](docs/ApprovalsApi.md#listexecutionapprovals) | **GET** /api/v1/approvals/execution/{executionId} | List approvals for one execution
*ApprovalsApi* | [**rejectApproval**](docs/ApprovalsApi.md#rejectapproval) | **POST** /api/v1/approvals/{approvalId}/reject | Reject an approval
*ArtifactsApi* | [**getExecutionArtifact**](docs/ArtifactsApi.md#getexecutionartifact) | **GET** /api/v1/executions/{id}/artifacts/{aid} | Get a single artifact\&#39;s metadata
*ArtifactsApi* | [**listExecutionArtifacts**](docs/ArtifactsApi.md#listexecutionartifacts) | **GET** /api/v1/executions/{id}/artifacts | List artifacts produced by an execution
*ExecutionsApi* | [**cancelExecution**](docs/ExecutionsApi.md#cancelexecution) | **POST** /api/v1/executions/{id}/cancel | Cancel a running execution
*ExecutionsApi* | [**getExecution**](docs/ExecutionsApi.md#getexecution) | **GET** /api/v1/executions/{id} | Get execution status
*ExecutionsApi* | [**getExecutionResult**](docs/ExecutionsApi.md#getexecutionresult) | **GET** /api/v1/executions/{id}/result | Get the final result of an execution
*ExecutionsApi* | [**listExecutions**](docs/ExecutionsApi.md#listexecutions) | **GET** /api/v1/executions | List executions
*WebhookManagementApi* | [**createWebhook**](docs/WebhookManagementApi.md#createwebhookoperation) | **POST** /api/webhooks | Create a webhook
*WebhookManagementApi* | [**deleteWebhook**](docs/WebhookManagementApi.md#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
*WebhookManagementApi* | [**getWebhook**](docs/WebhookManagementApi.md#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
*WebhookManagementApi* | [**getWebhookStats**](docs/WebhookManagementApi.md#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
*WebhookManagementApi* | [**listWebhooks**](docs/WebhookManagementApi.md#listwebhooks) | **GET** /api/webhooks | List the caller\&#39;s webhooks
*WebhookManagementApi* | [**listWorkflowWebhooks**](docs/WebhookManagementApi.md#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow\&#39;s webhooks
*WebhookManagementApi* | [**updateWebhook**](docs/WebhookManagementApi.md#updatewebhookoperation) | **PUT** /api/webhooks/{webhookId} | Update a webhook
*WebhookTriggersApi* | [**respondToApprovalViaLink**](docs/WebhookTriggersApi.md#respondtoapprovalvialink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
*WebhookTriggersApi* | [**respondToApprovalViaWebhook**](docs/WebhookTriggersApi.md#respondtoapprovalviawebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook
*WebhookTriggersApi* | [**triggerWebhook**](docs/WebhookTriggersApi.md#triggerwebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
*WebhookTriggersApi* | [**triggerWebhookLegacy**](docs/WebhookTriggersApi.md#triggerwebhooklegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)
*WorkflowsApi* | [**executeWorkflow**](docs/WorkflowsApi.md#executeworkflowoperation) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution
*WorkflowsApi* | [**getWorkflow**](docs/WorkflowsApi.md#getworkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition
*WorkflowsApi* | [**listWorkflows**](docs/WorkflowsApi.md#listworkflows) | **GET** /api/v1/workflows | List the caller\&#39;s workflows


### Models

- [AgentEventDto](docs/AgentEventDto.md)
- [ApprovalDecisionRequest](docs/ApprovalDecisionRequest.md)
- [ApprovalListResponse](docs/ApprovalListResponse.md)
- [ApprovalRecord](docs/ApprovalRecord.md)
- [ApprovalReviewableGroup](docs/ApprovalReviewableGroup.md)
- [ApprovalStatusEnum](docs/ApprovalStatusEnum.md)
- [ApprovalWebhookRequest](docs/ApprovalWebhookRequest.md)
- [ApprovalWebhookResult](docs/ApprovalWebhookResult.md)
- [ArtifactDto](docs/ArtifactDto.md)
- [ArtifactListEnvelope](docs/ArtifactListEnvelope.md)
- [CancelExecutionResponse](docs/CancelExecutionResponse.md)
- [CreateWebhookRequest](docs/CreateWebhookRequest.md)
- [ErrorResponse](docs/ErrorResponse.md)
- [ExecuteWorkflowRequest](docs/ExecuteWorkflowRequest.md)
- [ExecutionExternalMessageSummaryDto](docs/ExecutionExternalMessageSummaryDto.md)
- [ExecutionResponse](docs/ExecutionResponse.md)
- [ExecutionResult](docs/ExecutionResult.md)
- [ExecutionStatus](docs/ExecutionStatus.md)
- [ExecutionStatusEnum](docs/ExecutionStatusEnum.md)
- [ListWebhooks200Response](docs/ListWebhooks200Response.md)
- [ListWorkflows200Response](docs/ListWorkflows200Response.md)
- [ModelRegionRestrictedError](docs/ModelRegionRestrictedError.md)
- [ModuleInputSpecDto](docs/ModuleInputSpecDto.md)
- [ModuleOutputSpecDto](docs/ModuleOutputSpecDto.md)
- [ModuleUsageExampleDto](docs/ModuleUsageExampleDto.md)
- [PaginatedExecutions](docs/PaginatedExecutions.md)
- [PaginatedWebhooks](docs/PaginatedWebhooks.md)
- [PaginatedWorkflows](docs/PaginatedWorkflows.md)
- [RateLimitError](docs/RateLimitError.md)
- [ReviewableActionColumnDto](docs/ReviewableActionColumnDto.md)
- [StepResult](docs/StepResult.md)
- [UpdateWebhookRequest](docs/UpdateWebhookRequest.md)
- [WebhookRegistration](docs/WebhookRegistration.md)
- [WebhookStatsBreakdownItem](docs/WebhookStatsBreakdownItem.md)
- [WebhookStatsPoint](docs/WebhookStatsPoint.md)
- [WebhookStatsRecentEvent](docs/WebhookStatsRecentEvent.md)
- [WebhookStatsResponse](docs/WebhookStatsResponse.md)
- [WebhookTriggerResponse](docs/WebhookTriggerResponse.md)
- [WorkflowDto](docs/WorkflowDto.md)
- [WorkflowListEnvelope](docs/WorkflowListEnvelope.md)
- [WorkflowModuleContractDto](docs/WorkflowModuleContractDto.md)
- [WorkflowPermissionsDto](docs/WorkflowPermissionsDto.md)

### Authorization


Authentication schemes defined for the API:
<a id="ApiKeyAuth"></a>
#### ApiKeyAuth


- **Type**: HTTP Bearer Token authentication (dyk_<id>_<secret>)
<a id="ApiKeyHeader"></a>
#### ApiKeyHeader


- **Type**: API key
- **API key parameter name**: `X-API-Key`
- **Location**: HTTP header
<a id="ApiKeyQuery"></a>
#### ApiKeyQuery


- **Type**: API key
- **API key parameter name**: `api_key`
- **Location**: URL query string
<a id="WebhookSignature"></a>
#### WebhookSignature


- **Type**: API key
- **API key parameter name**: `X-Webhook-Signature`
- **Location**: HTTP header
<a id="SessionAuth"></a>
#### SessionAuth


- **Type**: HTTP Bearer Token authentication

## About

This TypeScript SDK client supports the [Fetch API](https://fetch.spec.whatwg.org/)
and is automatically generated by the
[OpenAPI Generator](https://openapi-generator.tech) project:

- API version: `1.0.0`
- Package version: `1.0.0`
- Generator version: `7.23.0`
- Build package: `org.openapitools.codegen.languages.TypeScriptFetchClientCodegen`

The generated npm module supports the following:

- Environments
  * Node.js
  * Webpack
  * Browserify
- Language levels
  * ES5 - you must have a Promises/A+ library installed
  * ES6
- Module systems
  * CommonJS
  * ES6 module system


## Development

### Building

To build the TypeScript source code, you need to have Node.js and npm installed.
After cloning the repository, navigate to the project directory and run:

```bash
npm install
npm run build
```

### Publishing

Once you've built the package, you can publish it to npm:

```bash
npm publish
```

## License

[Proprietary]()
