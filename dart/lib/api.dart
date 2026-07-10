//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

library openapi.api;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'api_client.dart';
part 'api_helper.dart';
part 'api_exception.dart';
part 'auth/authentication.dart';
part 'auth/api_key_auth.dart';
part 'auth/oauth.dart';
part 'auth/http_basic_auth.dart';
part 'auth/http_bearer_auth.dart';

part 'api/approvals_api.dart';
part 'api/artifacts_api.dart';
part 'api/executions_api.dart';
part 'api/webhook_management_api.dart';
part 'api/webhook_triggers_api.dart';
part 'api/workflows_api.dart';

part 'model/agent_event_dto.dart';
part 'model/approval_decision_request.dart';
part 'model/approval_list_response.dart';
part 'model/approval_record.dart';
part 'model/approval_reviewable_group.dart';
part 'model/approval_status_enum.dart';
part 'model/approval_webhook_request.dart';
part 'model/approval_webhook_result.dart';
part 'model/artifact_dto.dart';
part 'model/artifact_list_envelope.dart';
part 'model/cancel_execution_response.dart';
part 'model/create_webhook_request.dart';
part 'model/error_response.dart';
part 'model/execute_workflow_request.dart';
part 'model/execution_external_message_summary_dto.dart';
part 'model/execution_response.dart';
part 'model/execution_result.dart';
part 'model/execution_status.dart';
part 'model/execution_status_enum.dart';
part 'model/list_webhooks200_response.dart';
part 'model/list_workflows200_response.dart';
part 'model/model_region_restricted_error.dart';
part 'model/module_input_spec_dto.dart';
part 'model/module_output_spec_dto.dart';
part 'model/module_usage_example_dto.dart';
part 'model/paginated_executions.dart';
part 'model/paginated_webhooks.dart';
part 'model/paginated_workflows.dart';
part 'model/rate_limit_error.dart';
part 'model/reviewable_action_column_dto.dart';
part 'model/step_result.dart';
part 'model/update_webhook_request.dart';
part 'model/webhook_registration.dart';
part 'model/webhook_stats_breakdown_item.dart';
part 'model/webhook_stats_point.dart';
part 'model/webhook_stats_recent_event.dart';
part 'model/webhook_stats_response.dart';
part 'model/webhook_trigger_response.dart';
part 'model/workflow_dto.dart';
part 'model/workflow_list_envelope.dart';
part 'model/workflow_module_contract_dto.dart';
part 'model/workflow_permissions_dto.dart';


/// An [ApiClient] instance that uses the default values obtained from
/// the OpenAPI specification file.
var defaultApiClient = ApiClient();

const _delimiters = {'csv': ',', 'ssv': ' ', 'tsv': '\t', 'pipes': '|'};
const _dateEpochMarker = 'epoch';
const _deepEquality = DeepCollectionEquality();
final _dateFormatter = DateFormat('yyyy-MM-dd');
final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

bool _isEpochMarker(String? pattern) => pattern == _dateEpochMarker || pattern == '/$_dateEpochMarker/';
