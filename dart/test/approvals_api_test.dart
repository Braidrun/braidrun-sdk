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


/// tests for ApprovalsApi
void main() {
  // final instance = ApprovalsApi();

  group('tests for ApprovalsApi', () {
    // Approve an approval
    //
    // Approves a pending approval. Optionally attaches a comment and an edited subset of reviewable items.  **Required scope:** `APPROVAL_RESPOND`. 
    //
    //Future<ApprovalRecord> approveApproval(String approvalId, { ApprovalDecisionRequest approvalDecisionRequest }) async
    test('test approveApproval', () async {
      // TODO
    });

    // Get a single approval
    //
    // Returns one approval with its full `reviewableGroups[].items` payload.  **Required scope:** `APPROVAL_RESPOND`. 
    //
    //Future<ApprovalRecord> getApproval(String approvalId) async
    test('test getApproval', () async {
      // TODO
    });

    // List approvals
    //
    // Lists approvals the caller may see. Item-level review data is stripped from the list response to keep it small; fetch a single approval to get the full `reviewableGroups[].items`.  **Required scope:** `APPROVAL_RESPOND`. 
    //
    //Future<ApprovalListResponse> listApprovals({ ApprovalStatusEnum status, int page, int size }) async
    test('test listApprovals', () async {
      // TODO
    });

    // List approvals for one execution
    //
    // Lists the approvals raised by a single execution. As with the top-level list, item-level review data is stripped.  **Required scope:** `APPROVAL_RESPOND`. 
    //
    //Future<ApprovalListResponse> listExecutionApprovals(String executionId, { int page, int size }) async
    test('test listExecutionApprovals', () async {
      // TODO
    });

    // Reject an approval
    //
    // Rejects a pending approval, optionally attaching a comment.  **Required scope:** `APPROVAL_RESPOND`. 
    //
    //Future<ApprovalRecord> rejectApproval(String approvalId, { ApprovalDecisionRequest approvalDecisionRequest }) async
    test('test rejectApproval', () async {
      // TODO
    });

  });
}
