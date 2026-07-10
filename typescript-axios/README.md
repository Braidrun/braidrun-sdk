## braidrun-sdk-axios@1.0.0

This generator creates TypeScript/JavaScript client that utilizes [axios](https://github.com/axios/axios). The generated Node module can be used in the following environments:

Environment
* Node.js
* Webpack
* Browserify

Language level
* ES5 - you must have a Promises/A+ library installed
* ES6

Module system
* CommonJS
* ES6 module system

It can be used in both TypeScript and JavaScript. In TypeScript, the definition will be automatically resolved via `package.json`. ([Reference](https://www.typescriptlang.org/docs/handbook/declaration-files/consumption.html))

### Building

To build and compile the typescript sources to javascript use:
```
npm install
npm run build
```

### Publishing

First build the package then run `npm publish`

### Consuming

navigate to the folder of your consuming project and run one of the following commands.

_published:_

```
npm install braidrun-sdk-axios@1.0.0 --save
```

_unPublished (not recommended):_

```
npm install PATH_TO_GENERATED_PACKAGE --save
```

### Documentation for API Endpoints

All URIs are relative to *https://braidrun.com*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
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
*WebhookManagementApi* | [**createWebhook**](docs/WebhookManagementApi.md#createwebhook) | **POST** /api/webhooks | Create a webhook
*WebhookManagementApi* | [**deleteWebhook**](docs/WebhookManagementApi.md#deletewebhook) | **DELETE** /api/webhooks/{webhookId} | Delete a webhook
*WebhookManagementApi* | [**getWebhook**](docs/WebhookManagementApi.md#getwebhook) | **GET** /api/webhooks/{webhookId} | Get a webhook by id
*WebhookManagementApi* | [**getWebhookStats**](docs/WebhookManagementApi.md#getwebhookstats) | **GET** /api/webhooks/{webhookId}/stats | Get delivery statistics for a webhook
*WebhookManagementApi* | [**listWebhooks**](docs/WebhookManagementApi.md#listwebhooks) | **GET** /api/webhooks | List the caller\&#39;s webhooks
*WebhookManagementApi* | [**listWorkflowWebhooks**](docs/WebhookManagementApi.md#listworkflowwebhooks) | **GET** /api/webhooks/workflows/{workflowId} | List a workflow\&#39;s webhooks
*WebhookManagementApi* | [**updateWebhook**](docs/WebhookManagementApi.md#updatewebhook) | **PUT** /api/webhooks/{webhookId} | Update a webhook
*WebhookTriggersApi* | [**respondToApprovalViaLink**](docs/WebhookTriggersApi.md#respondtoapprovalvialink) | **GET** /api/webhook-trigger/approval/{approvalId}/{decision} | Approve or reject an approval via a one-click link (returns HTML)
*WebhookTriggersApi* | [**respondToApprovalViaWebhook**](docs/WebhookTriggersApi.md#respondtoapprovalviawebhook) | **POST** /api/webhook-trigger/approval | Approve or reject an approval via webhook
*WebhookTriggersApi* | [**triggerWebhook**](docs/WebhookTriggersApi.md#triggerwebhook) | **POST** /api/webhooks/{webhookId}/trigger | Trigger a workflow via its webhook
*WebhookTriggersApi* | [**triggerWebhookLegacy**](docs/WebhookTriggersApi.md#triggerwebhooklegacy) | **POST** /api/webhook-trigger/{webhookId} | Trigger a workflow via its webhook (legacy URL)
*WorkflowsApi* | [**executeWorkflow**](docs/WorkflowsApi.md#executeworkflow) | **POST** /api/v1/workflows/{id}/executions | Start a workflow execution
*WorkflowsApi* | [**getWorkflow**](docs/WorkflowsApi.md#getworkflow) | **GET** /api/v1/workflows/{id} | Get a single workflow definition
*WorkflowsApi* | [**listWorkflows**](docs/WorkflowsApi.md#listworkflows) | **GET** /api/v1/workflows | List the caller\&#39;s workflows


### Documentation For Models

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


<a id="documentation-for-authorization"></a>
## Documentation For Authorization


Authentication schemes defined for the API:
<a id="ApiKeyAuth"></a>
### ApiKeyAuth

- **Type**: Bearer authentication (dyk_<id>_<secret>)

<a id="ApiKeyHeader"></a>
### ApiKeyHeader

- **Type**: API key
- **API key parameter name**: X-API-Key
- **Location**: HTTP header

<a id="ApiKeyQuery"></a>
### ApiKeyQuery

- **Type**: API key
- **API key parameter name**: api_key
- **Location**: URL query string

<a id="WebhookSignature"></a>
### WebhookSignature

- **Type**: API key
- **API key parameter name**: X-Webhook-Signature
- **Location**: HTTP header

<a id="SessionAuth"></a>
### SessionAuth

- **Type**: Bearer authentication

