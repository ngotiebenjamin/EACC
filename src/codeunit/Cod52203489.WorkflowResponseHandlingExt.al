codeunit 52203489 "Workflow Response Handling Ext"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', true, true)]
    local procedure AddResponsePredecessors(ResponseFunctionName: Code[128])
    var
        WorkflowEventHandling: Codeunit "Workflow Event Handling Ext";
        WorkflowResponseHandling: Codeunit "Workflow Response Handling";
    begin
        case ResponseFunctionName of
            WorkflowResponseHandling.SetStatusToPendingApprovalCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendHrJobsForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeChangeRequestForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendLeaveAppForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendLeavePlanForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendLeaveRecallForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnOvertimeApplicationForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendAppraisalGoalsForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendJobRequisitionForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendTrainingApplicationForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeExitForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendRequestHeaderForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendPayrollForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendShortlistingCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendInterviewCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendTrainingNeedForApprovalCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendGroupTrainingForApprovalCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendRecruitmentPlanForApprovalCode());
                end;
            WorkflowResponseHandling.CreateApprovalRequestsCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendHrJobsForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeChangeRequestForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendLeaveAppForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendLeavePlanForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendLeaveRecallForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnOvertimeApplicationForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendAppraisalGoalsForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendJobRequisitionForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendTrainingApplicationForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeExitForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendRequestHeaderForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendPayrollForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendShortlistingCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendInterviewCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendTrainingNeedForApprovalCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendGroupTrainingForApprovalCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendRecruitmentPlanForApprovalCode());
                end;
            WorkflowResponseHandling.SendApprovalRequestForApprovalCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendHrJobsForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeChangeRequestForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendLeaveAppForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendLeavePlanForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendLeaveRecallForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnOvertimeApplicationForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendAppraisalGoalsForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendJobRequisitionForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendTrainingApplicationForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeExitForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendEmployeeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendRequestHeaderForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendPayrollForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendShortlistingCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendInterviewCommitteeForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendTrainingNeedForApprovalCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendGroupTrainingForApprovalCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendRecruitmentPlanForApprovalCode());
                end;
            WorkflowResponseHandling.OpenDocumentCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelHrJobsApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelEmployeeChangeRequestApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelLeaveAppApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelLeavePlanApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelLeaveRecallApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelOvertimeApplicationApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelAppraisalGoalsApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelJobRequisitionApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelTrainingApplicationApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelEmployeeExitApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelEmployeeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelRequestHeaderApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelPayrollApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelCommitteeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelShortlistingCommitteeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelInterviewCommitteeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelTrainingNeedApprovalRequestCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelGroupTrainingApprovalRequestCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelRecruitmentPlanApprovalRequestCode());
                end;
            WorkflowResponseHandling.CancelAllApprovalRequestsCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelHrJobsApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelEmployeeChangeRequestApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelLeaveAppApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelLeavePlanApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelLeaveRecallApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelOvertimeApplicationApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelAppraisalGoalsApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelJobRequisitionApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelTrainingApplicationApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelEmployeeExitApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelEmployeeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelRequestHeaderApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelPayrollApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelCommitteeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelShortlistingCommitteeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelInterviewCommitteeApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelTrainingNeedApprovalRequestCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelGroupTrainingApprovalRequestCode());
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelRecruitmentPlanApprovalRequestCode());
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', true, true)]
    local procedure ReleaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        ReleaseCustomDocuments: Codeunit "Release Custom Documents";
        HRJobs: Record "HR Jobs";
        EmployeeChangeRequest: Record "Employee Change Request";
        LeaveApps: Record "Leave Application";
        LeavePlan: Record "Leave Plan";
        LeaveRecall: Record "Leave Recall";
        OvertimeApp: Record "Employee Overtime Application";
        JobRequisition: Record "Job Requisition";
        TrainingApp: Record "Training Application";
        EmployeeExit: Record "Employee Exit";
        Employee: Record Employee;
        RequestHeader: Record "Request Header";
        PayrollPeriods: Record "Payroll Periods";
        CommitteeHeader: Record "Committee Header";
        ShortlistingCommittee: Record "Shortlisting Committee";
        InterviewingCommittee: Record "Interviewing Committee";
        TrainingNeed: Record "Training Need";
        GroupTraining: Record "Group Training Header";
        RecruitmentPlan: Record "Recruitment Plan";
    begin
        case RecRef.Number of
            DATABASE::"HR Jobs":
                begin
                    RecRef.SetTable(HRJobs);
                    ReleaseCustomDocuments.IanPerformManualReleaseHrJobs(HRJobs);
                    Handled := true;
                end;
            DATABASE::"Employee Change Request":
                begin
                    RecRef.SetTable(EmployeeChangeRequest);
                    ReleaseCustomDocuments.IanPerformManualReleaseEmployeeChangeRequest(EmployeeChangeRequest);
                    Handled := true;
                end;
            DATABASE::"Leave Application":
                begin
                    RecRef.SetTable(LeaveApps);
                    ReleaseCustomDocuments.IanPerformManualReleaseLeaveApplication(Leaveapps);
                    Handled := true;
                end;
            DATABASE::"Leave Plan":
                begin
                    RecRef.SetTable(LeavePlan);
                    ReleaseCustomDocuments.IanPerformManualReleaseLeavePlan(LeavePlan);
                    Handled := true;
                end;
            DATABASE::"Leave Recall":
                begin
                    RecRef.SetTable(LeaveRecall);
                    ReleaseCustomDocuments.IanPerformManualReleaseLeaveRecall(LeaveRecall);
                    Handled := true;
                end;
            DATABASE::"Employee Overtime Application":
                begin
                    RecRef.SetTable(OvertimeApp);
                    ReleaseCustomDocuments.IanPerformManualReleaseOvertimeApplication(OvertimeApp);
                    Handled := true;
                end;
            DATABASE::"Job Requisition":
                begin
                    RecRef.SetTable(JobRequisition);
                    ReleaseCustomDocuments.IanPerformManualReleaseJobRequsition(JobRequisition);
                    Handled := true;
                end;
            DATABASE::"Employee Exit":
                begin
                    RecRef.SetTable(EmployeeExit);
                    ReleaseCustomDocuments.IanPerformManualReleaseEmployeeExit(EmployeeExit);
                    Handled := true;
                end;
            DATABASE::Employee:
                begin
                    RecRef.SetTable(Employee);
                    ReleaseCustomDocuments.IanPerformManualReleaseEmployee(Employee);
                    Handled := true;
                end;
            DATABASE::"Request Header":
                begin
                    RecRef.SetTable(RequestHeader);
                    ReleaseCustomDocuments.IanPerformManualReleaseRequestHeader(RequestHeader);
                    Handled := true;
                end;
            DATABASE::"Payroll Periods":
                begin
                    RecRef.SetTable(PayrollPeriods);
                    PayrollPeriods.Status := PayrollPeriods.Status::Approved;
                    PayrollPeriods.Modify();
                    Handled := true;
                end;
            DATABASE::"Training Application":
                begin
                    RecRef.SetTable(TrainingApp);
                    TrainingApp.Status := TrainingApp.Status::Approved;
                    TrainingApp.Modify();
                    Handled := true;
                end;
            DATABASE::"Committee Header":
                begin
                    RecRef.SetTable(CommitteeHeader);
                    ReleaseCustomDocuments.IanPerformManualReleaseCommittee(CommitteeHeader);
                    Handled := true;
                end;
            DATABASE::"Shortlisting Committee":
                begin
                    RecRef.SetTable(ShortlistingCommittee);
                    ReleaseCustomDocuments.IanPerformManualReleaseShortlistingCommittee(ShortlistingCommittee);
                    Handled := true;
                end;
            DATABASE::"Interviewing Committee":
                begin
                    RecRef.SetTable(InterviewingCommittee);
                    ReleaseCustomDocuments.IanPerformManualReleaseInterviewingCommittee(InterviewingCommittee);
                    Handled := true;
                end;
            DATABASE::"Training Need":
                begin
                    RecRef.SetTable(TrainingNeed);
                    ReleaseCustomDocuments.IanPerformManualReleaseTrainingNeed(TrainingNeed);
                    Handled := true;
                end;
            DATABASE::"Group Training Header":
                begin
                    RecRef.SetTable(GroupTraining);
                    ReleaseCustomDocuments.IanPerformManualReleaseGroupTraining(GroupTraining);
                    Handled := true;
                end;
            DATABASE::"Recruitment Plan":
                begin
                    RecRef.SetTable(RecruitmentPlan);
                    ReleaseCustomDocuments.IanPerformManualReleaseRecruitmentPlan(RecruitmentPlan);
                    Handled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', true, true)]
    local procedure OpenDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        ReleaseCustomDocuments: Codeunit "Release Custom Documents";
        HRJobs: Record "HR Jobs";
        EmployeeChangeRequest: Record "Employee Change Request";
        LeaveApps: Record "Leave Application";
        LeavePlan: Record "Leave Plan";
        LeaveRecall: Record "Leave Recall";
        OvertimeApp: Record "Employee Overtime Application";
        JobRequisition: Record "Job Requisition";
        TrainingApp: Record "Training Application";
        EmployeeExit: Record "Employee Exit";
        Employee: Record Employee;
        RequestHeader: Record "Request Header";
        PayrollPeriods: Record "Payroll Periods";
        CommitteeHeader: Record "Committee Header";
        ShortlistingCommittee: Record "Shortlisting Committee";
        InterviewingCommittee: Record "Interviewing Committee";
        TrainingNeed: Record "Training Need";
        GroupTraining: Record "Group Training Header";
        RecruitmentPlan: Record "Recruitment Plan";
    begin
        case RecRef.Number of
            DATABASE::"HR Jobs":
                begin
                    RecRef.SetTable(HRJobs);
                    ReleaseCustomDocuments.IanPerformManualReopenHrJobs(HRJobs);
                    Handled := true;
                end;
            DATABASE::"Employee Change Request":
                begin
                    RecRef.SetTable(EmployeeChangeRequest);
                    ReleaseCustomDocuments.IanPerformManualReleaseEmployeeChangeRequest(EmployeeChangeRequest);
                    Handled := true;
                end;
            DATABASE::"Leave Application":
                begin
                    RecRef.SetTable(LeaveApps);
                    ReleaseCustomDocuments.IanPerformManualReopenLeaveApplication(Leaveapps);
                    Handled := true;
                end;
            DATABASE::"Leave Plan":
                begin
                    RecRef.SetTable(LeavePlan);
                    ReleaseCustomDocuments.IanPerformManualReopenLeavePlan(LeavePlan);
                    Handled := true;
                end;
            DATABASE::"Leave Recall":
                begin
                    RecRef.SetTable(LeaveRecall);
                    ReleaseCustomDocuments.IanPerformManualReopenLeaveRecall(LeaveRecall);
                    Handled := true;
                end;
            DATABASE::"Employee Overtime Application":
                begin
                    RecRef.SetTable(OvertimeApp);
                    ReleaseCustomDocuments.IanPerformManualReopenOvertimeApplication(OvertimeApp);
                    Handled := true;
                end;
            DATABASE::"Employee":
                begin
                    RecRef.SetTable(Employee);
                    ReleaseCustomDocuments.IanPerformManualReopenEmployee(Employee);
                    Handled := true;
                end;
            DATABASE::"Job Requisition":
                begin
                    RecRef.SetTable(JobRequisition);
                    ReleaseCustomDocuments.IanPerformManualReopenJobRequsition(JobRequisition);
                    Handled := true;
                end;
            DATABASE::"Employee Exit":
                begin
                    RecRef.SetTable(EmployeeExit);
                    ReleaseCustomDocuments.IanPerformManualReopenEmployeeExit(EmployeeExit);
                    Handled := true;
                end;
            DATABASE::Employee:
                begin
                    RecRef.SetTable(Employee);
                    ReleaseCustomDocuments.IanPerformManualReopenEmployee(Employee);
                    Handled := true;
                end;
            DATABASE::"Request Header":
                begin
                    RecRef.SetTable(RequestHeader);
                    ReleaseCustomDocuments.IanPerformManualReopenRequestHeader(RequestHeader);
                    Handled := true;
                    Handled := true;
                end;
            DATABASE::"Payroll Periods":
                begin
                    RecRef.SetTable(PayrollPeriods);
                    PayrollPeriods.Status := PayrollPeriods.Status::New;
                    PayrollPeriods.Modify();
                    Handled := true;
                end;
            DATABASE::"Training Application":
                begin
                    RecRef.SetTable(TrainingApp);
                    TrainingApp.Status := TrainingApp.Status::New;
                    TrainingApp.Modify();
                    Handled := true;
                end;
            DATABASE::"Committee Header":
                begin
                    RecRef.SetTable(CommitteeHeader);
                    ReleaseCustomDocuments.IanPerformManualReopenCommittee(CommitteeHeader);
                    Handled := true;
                end;
            DATABASE::"Shortlisting Committee":
                begin
                    RecRef.SetTable(ShortlistingCommittee);
                    ReleaseCustomDocuments.IanPerformManualReopenShortlistingCommittee(ShortlistingCommittee);
                    Handled := true;
                end;
            DATABASE::"Interviewing Committee":
                begin
                    RecRef.SetTable(InterviewingCommittee);
                    ReleaseCustomDocuments.IanPerformManualReopenInterviewingCommittee(InterviewingCommittee);
                    Handled := true;
                end;
            DATABASE::"Training Need":
                begin
                    RecRef.SetTable(TrainingNeed);
                    ReleaseCustomDocuments.IanPerformManualReopenTrainingNeed(TrainingNeed);
                    Handled := true;
                end;
            DATABASE::"Group Training Header":
                begin
                    RecRef.SetTable(GroupTraining);
                    ReleaseCustomDocuments.IanPerformManualReopenGroupTraining(GroupTraining);
                    Handled := true;
                end;
            DATABASE::"Recruitment Plan":
                begin
                    RecRef.SetTable(RecruitmentPlan);
                    ReleaseCustomDocuments.IanPerformManualReopenRecruitmentPlan(RecruitmentPlan);
                    Handled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnExecuteWorkflowResponse', '', false, false)]
    local procedure OnExecuteWorkflowResponse(var ResponseExecuted: Boolean; var Variant: Variant; xVariant: Variant; ResponseWorkflowStepInstance: Record "Workflow Step Instance")
    begin
    end;

    procedure SendEmailWithAttachment()
    var
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Ostream: OutStream;
        Istream: InStream;
        Tempblob: Codeunit "Temp Blob";
        RecRef: RecordRef;
        FRef: FieldRef;
        Recepients: list of [Text];
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Notification Management", 'OnGetDocumentTypeAndNumber', '', true, true)]
    procedure "Notification Management_OnGetDocumentTypeAndNumber"(var RecRef: RecordRef; var DocumentType: Text; var DocumentNo: Text; var IsHandled: Boolean)
    var
        FieldRef: FieldRef;
    begin
        case RecRef.Number of
            Database::"Request Header":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            // Database::"Leave Application":
            //     begin
            //         DocumentType := RecRef.Caption;
            //         FieldRef := RecRef.Field(2);
            //         DocumentNo := Format(FieldRef.Value);
            //         IsHandled := true;
            //     end;

            Database::"Bank Acc. Reconciliation":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Leave Recall":
                begin
                    DocumentType := RecRef.caption;
                    FieldRef := RecRef.field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Employee Overtime Application":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Employee Change Request":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Job Requisition":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Training Application":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Employee Exit":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::Employee:
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"HR Jobs":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Payroll Periods":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Committee Header":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Shortlisting Committee":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Interviewing Committee":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Training Need":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Group Training Header":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
            Database::"Recruitment Plan":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(1);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;
        end;
    end;
    /*************Customize notification report mail*****************************/
    [EventSubscriber(ObjectType::Report, Report::"Notification Email", 'OnSetReportFieldPlaceholders', '', false, false)]
    local procedure OnSetReportFieldPlaceholders(RecRef: RecordRef; var Field1Label: Text; var Field1Value: Text; var Field2Label: Text; var Field2Value: Text; var Field3Label: Text; var Field3Value: Text)
    var
        Notif: Codeunit "Notification Entry Dispatcher";
        Customer: Record Customer;
        Vendor: Record Vendor;
        Item: Record Item;
        IncomingDocument: Record "Incoming Document";
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalBatch: Record "Gen. Journal Batch";
        ApprovalEntry: Record "Approval Entry";
        OverdueApprovalEntry: Record "Overdue Approval Entry";
        RecordDetails: Text;
        FieldRef: FieldRef;
        ReqHeader: Record "Request Header";
        EmpLeaveApp: Record "Leave Application";
        "End Date": Date;
        "Handed Over To": Code[30];
        "Application No.": Code[20];
        "Document No.": Code[20];
        Amount: Decimal;
        "Vendor No.": Code[20];
        "Vendor Name": Text[80];
        SourceRecRef: RecordRef;
        BankRecon: Record "Bank Acc. Reconciliation";
        CommitteeHeader: Record "Committee Header";
        Emp: Record Employee;
        HRJobs: Record "HR Jobs";
        EmployeeChangeRequest: Record "Employee Change Request";
        LeavePlan: Record "Leave Plan";
        LeaveRecall: Record "Leave Recall";
        OvertimeApp: Record "Employee Overtime Application";
        JobRequisition: Record "Job Requisition";
        TrainingApp: Record "Training Application";
        EmployeeExit: Record "Employee Exit";
        ShortListingCommittee: Record "Shortlisting Committee";
        InterviewingCommittee: Record "Interviewing Committee";
        TrainingNeed: Record "Training Need";
        GroupTraining: Record "Group Training Header";
        RecruitmentPlan: Record "Recruitment Plan";
        EmployeeNo: Code[20];
        EmployeeName: Text[80];
    begin
        case RecRef.Number of
            // Database::"Leave Application":
            //     begin
            //         RecRef.SetTable(EmpLeaveApp);
            //         Field1Label := 'No. Of Days Applied';
            //         Field1Value := FormatAmount(EmpLeaveApp."Days Applied");
            //         Field2Label := 'Employee';
            //         Field2Value := EmpLeaveApp."Employee Name" + ' (#' + Format(EmpLeaveApp."Employee No") + ')' + '   Start Date: ' + format(EmpLeaveApp."Start Date", 0, 0) + '   End Date: ' + format(EmpLeaveApp."End Date", 0, 0);
            //     end;
            Database::"Bank Acc. Reconciliation":
                begin
                    RecRef.SetTable(BankRecon);
                    Field1Label := 'Amount';
                    BankRecon.CalcFields("Total Applied Amount");
                    Field1Value := format(BankRecon."Total Applied Amount");
                    Field2Label := 'Bank';
                    Field2Value := BankRecon."Bank Account No.";
                end;
            Database::"Request Header":
                begin
                    RecRef.SetTable(ReqHeader);
                    Field1Label := 'Request Type';
                    Field1Value := Format(ReqHeader."Request Type");
                    Field2Label := 'Request No.';
                    Field2Value := ReqHeader."No.";
                end;
            Database::"Committee Header":
                begin
                    RecRef.SetTable(CommitteeHeader);
                    Field1Label := 'Committee No.';
                    Field1Value := CommitteeHeader."No.";
                    Field2Label := 'Details';
                    CommitteeHeader.CalcFields("No. of Members");
                    Field2Value := StrSubstNo('Committee Name: %1; Role: %2; Members %3', CommitteeHeader.Name, CommitteeHeader.Role, CommitteeHeader."No. of Members");
                end;
            Database::"HR Jobs":
                begin
                    RecRef.SetTable(HRJobs);
                    Field1Label := 'Reference No.';
                    Field1Value := HRJobs."Job ID";
                    Field2Label := 'Job Name';
                    Field2Value := HRJobs."Job Description";
                end;
            Database::"Employee Change Request":
                begin
                    RecRef.SetTable(EmployeeChangeRequest);
                    Field1Label := 'Employee No.';
                    Field1Value := EmployeeChangeRequest."Employee No";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Employee Name: %1; Type of Change: %2', EmployeeChangeRequest."Employee Name", EmployeeChangeRequest."Nature of Change");
                end;
            Database::"Leave Plan":
                begin
                    RecRef.SetTable(LeavePlan);
                    Field1Label := 'Leave Plan No.';
                    Field1Value := LeavePlan."Plan No.";
                    Field2Label := 'Details';
                    LeavePlan.CalcFields("No. of Staff");
                    Field2Value := StrSubstNo('Calendar: %1 ;  No. of Staff %2', LeavePlan."Leave Calendar Description", LeavePlan."No. of Staff");
                end;
            Database::"Leave Recall":
                begin
                    RecRef.SetTable(LeaveRecall);
                    Field1Label := 'Leave Recall No.';
                    Field1Value := LeaveRecall."Recall No";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Employee Name: %1;Leave Start Date: %2; Leave End Date: %3; Recalled From %4; Days Recalled %5; Recalled To %6', LeaveRecall."Employee Name", format(LeaveRecall."Start Date", 0, 0), format(LeaveRecall."End Date", 0, 0), LeaveRecall."Recall From", format(LeaveRecall."Days To Recall"), LeaveRecall."Recall To");
                end;
            Database::"Employee Overtime Application":
                begin
                    RecRef.SetTable(OvertimeApp);
                    Field1Label := 'Overtime Application No.';
                    Field1Value := OvertimeApp."No.";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Employee Name: %1; Date: %2; Hours: %3', OvertimeApp."Employee Name", format(OvertimeApp."Date", 0, 4), format(OvertimeApp."Hours Worked"));
                end;
            Database::"Job Requisition":
                begin
                    RecRef.SetTable(JobRequisition);
                    Field1Label := 'Job Requisition No.';
                    Field1Value := JobRequisition."Requisition No";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Job Title: %1; No. of Posts: %2', JobRequisition."Job Description", format(JobRequisition."No Posts"));
                end;
            Database::"Training Application":
                begin
                    RecRef.SetTable(TrainingApp);
                    Field1Label := 'Training Application No.';
                    Field1Value := TrainingApp."Application No";
                    Field2Label := 'Details';
                    TrainingApp.CalcFields("CPD Approved Cost");
                    Field2Value := StrSubstNo('Training Title: %1; Start Date: %2; End Date: %3; Venue: %4; Cost: %5', TrainingApp."Training Title", format(TrainingApp."Start Date", 0, 0), format(TrainingApp."End Date", 0, 0), TrainingApp.Venue, format(TrainingApp."CPD Approved Cost"));
                end;
            Database::"Employee Exit":
                begin
                    RecRef.SetTable(EmployeeExit);
                    Field1Label := 'Employee Exit No.';
                    Field1Value := EmployeeExit."Exit No";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Employee Name: %1; Exit Date: %2', EmployeeExit."Employee Name", format(EmployeeExit."Date of Exit", 0, 4));
                end;
            Database::Employee:
                begin
                    RecRef.SetTable(Emp);
                    Field1Label := 'Employee No.';
                    Field1Value := Emp."No.";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Employee Name: %1; Designation: %2; Grade: %3', Emp.FullName(), Emp."Job Description", Emp."Payroll Grade");
                end;
            Database::"Shortlisting Committee":
                begin
                    RecRef.SetTable(ShortListingCommittee);
                    Field1Label := 'Shortlisting Committee No.';
                    Field1Value := ShortListingCommittee."No";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Committee Name: %1; Role: %2', ShortListingCommittee."Requisition Purpose", '');
                end;
            Database::"Interviewing Committee":
                begin
                    RecRef.SetTable(InterviewingCommittee);
                    Field1Label := 'Interviewing Committee No.';
                    Field1Value := InterviewingCommittee."No";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Committee Name: %1; Role: %2', InterviewingCommittee."Requisition Purpose", '');
                end;
            Database::"Training Need":
                begin
                    RecRef.SetTable(TrainingNeed);
                    Field1Label := 'Training Need No.';
                    Field1Value := TrainingNeed."Document No";
                    Field2Label := 'Details';
                    Field2Value := StrSubstNo('Training Title: %1; Expected Start Date: %2; Expected End Date: %3', TrainingNeed."Training Title", format(TrainingNeed."Expected Start Date", 0, 0), format(TrainingNeed."Expected End Date", 0, 0));
                end;
            Database::"Group Training Header":
                begin
                    RecRef.SetTable(GroupTraining);
                    Field1Label := 'Group Training No.';
                    Field1Value := GroupTraining."Group Training No";
                    Field2Label := 'Details';
                    GroupTraining.CalcFields("Estimated Cost");
                    Field2Value := StrSubstNo('Training Title: %1;Expected Start Date: %2;Expected End Date: %3; Estimated Cost: %4', GroupTraining."Training Title", format(GroupTraining."Expected Start Date", 0, 0), format(GroupTraining."Expected End Date", 0, 0), format(GroupTraining."Estimated Cost"));
                end;
            Database::"Recruitment Plan":
                begin
                    RecRef.SetTable(RecruitmentPlan);
                    Field1Label := 'Recruitment Plan No.';
                    Field1Value := RecruitmentPlan."Budget Code";
                    Field2Label := 'Details';
                    RecruitmentPlan.CalcFields("Total Cost");
                    Field2Value := StrSubstNo('Description: %1; Total Cost: %2', RecruitmentPlan.Description, format(RecruitmentPlan."Total Cost"));
                end;
        end;
    End;


    local procedure FormatAmount(Amount: Decimal): Text
    begin
        exit(Format(Amount, 0, '<Precision,2><Standard Format,0>'));
    end;

    /********************************Change Notification Entry Email Subject ********************************/
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Notification Entry Dispatcher", 'OnBeforeCreateMailAndDispatch', '', false, false)]
    local procedure OnBeforeCreateMailAndDispatch(var NotificationEntry: Record "Notification Entry"; var MailSubject: Text; var Email: Text; var IsHandled: Boolean)
    var
        NotificationManagement: Codeunit "Notification Management";
        NotificationSetup: Record "Notification Setup";
        MailManagement: Codeunit "Mail Management";
        DocumentMailing: Codeunit "Document-Mailing";
        ErrorMessageMgt: Codeunit "Error Message Management";
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        SourceReference: RecordRef;
        DocumentRecRef: RecordRef;
        RecRef: RecordRef;
        AppRecRef: RecordRef;
        BodyText: Text;
        ErrorText: Text;
        IsEmailedSuccessfully: Boolean;
        AttachmentStream: InStream;
        SourceTables, SourceRelationTypes : List of [Integer];
        SourceIDs: List of [Guid];
        NotificationEntryDispatcher: Codeunit "Notification Entry Dispatcher";
        NotificationMailSubjectTxt: Label 'Notification overview';
        NoEmailAccountsErr: Label 'Cannot send the email. No email accounts have been added.';
        HtmlBodyFilePath: Text;
        LeaveApplication: Record "leave Application";
        DocAttachment: Record "Document Attachment";
        AttachmentOutStream: OutStream;
        ApprovalEntry: Record "Approval Entry";
        ApprovalEntry2: Record "Approval Entry";
        Test: Text;
    begin
       // MailSubject := GetDocumentTypeAndNumber(NotificationEntry) + ' ' + NotificationManagement.GetActionTextFor(NotificationEntry);
        // if NotificationEntry."Triggered By Record".TableNo = Database::"Approval Entry" then begin
        //     Clear(AppRecRef);
        //     AppRecRef := NotificationEntry."Triggered By Record".GetRecord();
        //     AppRecRef.SetTable(ApprovalEntry);
        //     Test := ApprovalEntry."Document No." + Format(ApprovalEntry."Entry No.");
        //     ApprovalEntry2.Reset();
        //     ApprovalEntry2.SetRange("Entry No.", ApprovalEntry."Entry No.");
        //     if ApprovalEntry2.FindFirst() then begin
        //         Clear(RecRef);
        //         RecRef := ApprovalEntry2."Record ID to Approve".GetRecord();
        //         case RecRef.Number of
        //             Database::"leave Application":
        //                 begin
        //                     RecRef.SetTable(LeaveApplication);
        //                     DocAttachment.Reset();
        //                     DocAttachment.SetRange("Table ID", Database::"leave Application");
        //                    // DocAttachment.SetRange("No.", LeaveApplication."Application No");
        //                     if DocAttachment.FindSet() then begin
        //                         repeat
        //                             TempBlob.CreateOutStream(AttachmentOutStream);
        //                             DocAttachment.ExportToStream(AttachmentOutStream);
        //                         until DocAttachment.Next() = 0;
        //                     end;
        //                 end;
        //         end;
        //     end;
        // end;
    end;

    // procedure DeleteServerFile(FilePath: Text): Boolean
    // var
    //     FileManagement: Codeunit "File Management";
    // begin
    //     FileManagement.IsAllowedPath(FilePath, false);
    //     if not File.Exists(FilePath) then
    //         exit(false);
    //     File.Erase(FilePath);
    //     exit(true);
    // end;

    procedure GetDocumentTypeAndNumber(var NotificationEntry: Record "Notification Entry"): Text
    var
        DataTypeManagement: Codeunit "Data Type Management";
        RecRef: RecordRef;
        ApprovalEntry: Record "Approval Entry";
    begin
        DataTypeManagement.GetRecordRef(NotificationEntry."Triggered By Record", RecRef);
        RecRef.SetTable(ApprovalEntry);
        exit(format(ApprovalEntry."Document Type") + ' ' + ApprovalEntry."Document No.")
    end;

}