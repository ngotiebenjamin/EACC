codeunit 52203430 "Approvals Mgmt. Ext"
{
    Permissions = tabledata "Approval Entry" = rimd;

    var
        WorkflowManagement: Codeunit "Workflow Management";
        ApprovalEntry: Record "Approval Entry";
        UnsupportedRecordTypeErr: Label 'Record type %1 is not supported by this workflow response.', Comment = 'Record type Customer is not supported by this workflow response.';
        WorkflowEventHandling: Codeunit "Workflow Event Handling Ext";
        NoWorkflowEnabledErr: Label 'No approval workflow for this record type is enabled.';
        NothingToApproveErr: Label 'There is nothing to approve.';

    local procedure "***********Hr Jobs**************"()
    begin
    end;

    procedure CheckHrJobsApprovalPossible(var HrJobs: Record "HR Jobs"): Boolean
    begin
        if not IsHrJobsApprovalsWorkflowEnabled(HrJobs) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    procedure IsHrJobsApprovalsWorkflowEnabled(var HrJobs: Record "HR Jobs"): Boolean
    begin

        exit(WorkflowManagement.CanExecuteWorkflow(HrJobs, WorkflowEventHandling.RunWorkflowOnSendHrJobsForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendHrJobsForApproval(var HrJobs: Record "HR Jobs")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelHrJobsApprovalRequest(var HrJobs: Record "HR Jobs")
    begin
    end;

    local procedure "***********Employee Change Request Jobs**************"()
    begin
    end;

    procedure CheckEmployeeChangeRequestApprovalPossible(var EmployeeChangeRequest: Record "Employee Change Request"): Boolean
    begin
        if not IsEmployeeChangeRequestApprovalsWorkflowEnabled(EmployeeChangeRequest) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    procedure IsEmployeeChangeRequestApprovalsWorkflowEnabled(var EmployeeChangeRequest: Record "Employee Change Request"): Boolean
    begin

        exit(WorkflowManagement.CanExecuteWorkflow(EmployeeChangeRequest, WorkflowEventHandling.RunWorkflowOnSendEmployeeChangeRequestForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendEmployeeChangeRequestForApproval(var EmployeeChangeRequest: Record "Employee Change Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelEmployeeChangeRequestApprovalRequest(var EmployeeChangeRequest: Record "Employee Change Request")
    begin
    end;

    local procedure "***************Leave Approval************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendLeaveAppForApproval(var LeaveApp: Record "Leave Application")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelLeaveAppApprovalRequest(var LeaveApp: Record "Leave Application")
    begin
    end;

    procedure IsLeaveAppApprovalsWorkflowEnabled(var LeaveApp: Record "Leave Application"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(LeaveApp, WorkflowEventHandling.RunWorkflowOnSendLeaveAppForApprovalCode));
    end;

    procedure CheckLeaveAppApprovalsWorkflowEnabled(var LeaveApp: Record "Leave Application"): Boolean
    var
        LeaveTypes: Record "Leave Types";
        LeaveTypeAttachementNames: Record "Leave Type Attachement Names";
        Attachements: Record "Document Attachment";
    begin
        if not IsLeaveAppApprovalsWorkflowEnabled(LeaveApp) then
            Error(NoWorkflowEnabledErr);

        LeaveTypeAttachementNames.Reset();
        LeaveTypeAttachementNames.SetRange("Leave Code", LeaveApp."Leave Code");
        LeaveTypeAttachementNames.SetFilter("Attachement Name", '<>%1', '');
        if LeaveTypeAttachementNames.FindSet then begin
            repeat
                Attachements.Reset();
                Attachements.SetRange("Table ID", Database::"Leave Application");
                Attachements.SetRange("No.", LeaveApp."Application No");
            // if not Attachements.FindFirst() then
            //     Error('%1 Must be attached for this leave type', LeaveTypeAttachementNames."Attachement Name");
            until LeaveTypeAttachementNames.Next = 0;
        end;

        exit(true);
    end;

    local procedure "***************Leave Plan************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendLeavePlanForApproval(var LeavePlan: Record "Leave Plan")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelLeavePlanApprovalRequest(var LeavePlan: Record "Leave Plan")
    begin
    end;

    procedure IsLeavePlanApprovalsWorkflowEnabled(var LeavePlan: Record "Leave Plan"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(LeavePlan, WorkflowEventHandling.RunWorkflowOnSendLeavePlanForApprovalCode));
    end;

    procedure CheckLeavePlanApprovalsWorkflowEnabled(var LeavePlan: Record "Leave Plan"): Boolean
    begin
        if not IsLeavePlanApprovalsWorkflowEnabled(LeavePlan) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************Leave Recall************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendLeaveRecallForApproval(var LeaveRecall: Record "Leave Recall")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelLeaveRecallApprovalRequest(var LeaveRecall: Record "Leave Recall")
    begin
    end;

    procedure IsLeaveRecallApprovalsWorkflowEnabled(var LeaveRecall: Record "Leave Recall"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(LeaveRecall, WorkflowEventHandling.RunWorkflowOnSendLeaveRecallForApprovalCode));
    end;

    procedure CheckLeaveRecallApprovalsWorkflowEnabled(var LeaveRecall: Record "Leave Recall"): Boolean
    begin
        if not IsLeaveRecallApprovalsWorkflowEnabled(LeaveRecall) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************OvertimeApplication************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendOvertimeApplicationForApproval(var OvertimeApp: Record "Employee Overtime Application")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelOvertimeApplicationApprovalRequest(var OvertimeApp: Record "Employee Overtime Application")
    begin
    end;

    procedure IsOvertimeApplicationApprovalsWorkflowEnabled(var OvertimeApp: Record "Employee Overtime Application"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(OvertimeApp, WorkflowEventHandling.RunWorkflowOnOvertimeApplicationForApprovalCode));
    end;

    procedure CheckOvertimeApplicationApprovalsWorkflowEnabled(var OvertimeApp: Record "Employee Overtime Application"): Boolean
    begin
        if not IsOvertimeApplicationApprovalsWorkflowEnabled(OvertimeApp) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************AppraisalGoals************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendAppraisalGoalsForApproval(var AppraisalHeader: Record "Appraisal Header")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelAppraisalGoalsApprovalRequest(var AppraisalHeader: Record "Appraisal Header")
    begin
    end;

    procedure IsAppraisalGoalsApprovalsWorkflowEnabled(var AppraisalHeader: Record "Appraisal Header"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(AppraisalHeader, WorkflowEventHandling.RunWorkflowOnSendAppraisalGoalsForApprovalCode));
    end;

    procedure CheckAppraisalGoalsApplicationApprovalsWorkflowEnabled(var AppraisalHeader: Record "Appraisal Header"): Boolean
    begin
        if not IsAppraisalGoalsApprovalsWorkflowEnabled(AppraisalHeader) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************Hr Job Requisition************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendJobRequisitionForApproval(var JobRequisition: Record "Job Requisition")
    begin

    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelJobRequisitionApprovalRequest(var JobRequisition: Record "Job Requisition")
    begin
    end;

    procedure IsAppraisalJobRequisitionWorkflowEnabled(var JobRequisition: Record "Job Requisition"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(JobRequisition, WorkflowEventHandling.RunWorkflowOnSendJobRequisitionForApprovalCode));
    end;

    procedure CheckJobRequisitionApprovalsWorkflowEnabled(var JobRequisition: Record "Job Requisition"): Boolean
    begin
        if not IsAppraisalJobRequisitionWorkflowEnabled(JobRequisition) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************Hr Training Application************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendTrainingApplicationForApproval(var TrainingApp: Record "Training Application")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelTrainingApplicationApprovalRequest(var TrainingApp: Record "Training Application")
    begin
    end;

    procedure IsAppraisalTrainingApplicationWorkflowEnabled(var TrainingApp: Record "Training Application"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(TrainingApp, WorkflowEventHandling.RunWorkflowOnSendTrainingApplicationForApprovalCode));
    end;

    procedure CheckTrainingApplicationApprovalsWorkflowEnabled(var TrainingApp: Record "Training Application"): Boolean
    begin
        if not IsAppraisalTrainingApplicationWorkflowEnabled(TrainingApp) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************Payroll************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendPayrollForApproval(var PayrollPeriod: Record "Payroll Periods")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelPayrollApprovalRequest(var PayrollPeriod: Record "Payroll Periods")
    begin
    end;

    procedure IsPayrollWorkflowEnabled(var PayrollPeriod: Record "Payroll Periods"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(PayrollPeriod, WorkflowEventHandling.RunWorkflowOnSendPayrollForApprovalCode));
    end;

    procedure CheckPayrollApprovalsWorkflowEnabled(var PayrollPeriod: Record "Payroll Periods"): Boolean
    begin
        if not IsPayrollWorkflowEnabled(PayrollPeriod) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************Employee Exit************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendEmployeeExitForApproval(var EmployeeExit: Record "Employee Exit")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelEmployeeExitApprovalRequest(var EmployeeExit: Record "Employee Exit")
    begin
    end;

    procedure IsEmployeeExitWorkflowEnabled(var EmployeeExit: Record "Employee Exit"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(EmployeeExit, WorkflowEventHandling.RunWorkflowOnSendEmployeeExitForApprovalCode));
    end;

    procedure CheckEmployeeExitApprovalsWorkflowEnabled(var EmployeeExit: Record "Employee Exit"): Boolean
    begin
        if not IsEmployeeExitWorkflowEnabled(EmployeeExit) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "***************Budget Adjustment************"()
    begin
    end;


    local procedure "***************Employee************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendEmployeeForApproval(var Employee: Record Employee)
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelEmployeeApprovalRequest(var Employee: Record Employee)
    begin
    end;

    procedure IsEmployeeWorkflowEnabled(var Employee: Record Employee): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(Employee, WorkflowEventHandling.RunWorkflowOnSendEmployeeForApprovalCode));
    end;

    procedure CheckEmployeeApprovalsWorkflowEnabled(var Employee: Record Employee): Boolean
    begin
        if not IsEmployeeWorkflowEnabled(Employee) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;

    local procedure "**************Custom Event Publishers******************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterGetApproverMemberGroups(SequenceNo: Integer; ApproverId: Code[70]; ApprovalEntry: Record "Approval Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeApproveDocument(var ApprovalEntry: Record "Approval Entry")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'IanOnBeforeApproveDocument', '', false, false)]
    local procedure IanCancelApprovalsofSameSequence(var ApprovalEntry: Record "Approval Entry")
    var
        ApprovalEntryVar: Record "Approval Entry";
    begin

        ApprovalEntryVar.Reset();
        ApprovalEntryVar.SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");
        ApprovalEntryVar.SetFilter("Approver ID", '<>%1', ApprovalEntry."Approver ID");
        ApprovalEntryVar.SetRange("Sequence No.", ApprovalEntry."Sequence No.");
        if ApprovalEntryVar.FindSet then begin
            repeat
                ApprovalEntryVar.Status := ApprovalEntryVar.Status::Canceled;
                ApprovalEntryVar.Modify(true);
            until ApprovalEntryVar.Next = 0;
        end;
    end;

    local procedure "***************Request Header************"()
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnSendRequestHeaderForApproval(var RequestHeader: Record "Request Header")
    begin
    end;

    [IntegrationEvent(false, false)]


    procedure OnCancelRequestHeaderApprovalRequest(var RequestHeader: Record "Request Header")
    begin
    end;

    procedure IsRequestHeaderWorkflowEnabled(var RequestHeader: Record "Request Header"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(RequestHeader, WorkflowEventHandling.RunWorkflowOnSendRequestHeaderForApprovalCode));
    end;

    procedure CheckRequestHeaderApprovalsWorkflowEnabled(var RequestHeader: Record "Request Header"): Boolean
    begin
        if not IsRequestHeaderWorkflowEnabled(RequestHeader) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;
    /******************************************Commitees******************************************/
    [IntegrationEvent(false, false)]
    procedure OnSendCommitteeForApproval(var Committee: Record "Committee Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelCommitteeApprovalRequest(var Committee: Record "Committee Header")
    begin
    end;

    procedure IsCommitteeWorkflowEnabled(var Committee: Record "Committee Header"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(Committee, WorkflowEventHandling.RunWorkflowOnSendCommitteeForApprovalCode));
    end;

    procedure CheckCommitteeApprovalsWorkflowEnabled(var Committee: Record "Committee Header"): Boolean
    begin
        if not IsCommitteeWorkflowEnabled(Committee) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;
    /******************************************Commitees******************************************/
    /******************************************Shortlisting Commitee******************************************/
    [IntegrationEvent(false, false)]
    procedure OnSendShortlistingCommitteeForApproval(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelShortlistingCommitteeApprovalRequest(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
    end;

    procedure IsShortlistingCommitteeWorkflowEnabled(var ShortlistingCommittee: Record "Shortlisting Committee"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(ShortlistingCommittee, WorkflowEventHandling.RunWorkflowOnSendShortlistingCommitteeForApprovalCode));
    end;

    procedure CheckShortlistingCommitteeApprovalsWorkflowEnabled(var ShortlistingCommittee: Record "Shortlisting Committee"): Boolean
    begin
        if not IsShortlistingCommitteeWorkflowEnabled(ShortlistingCommittee) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;
    /******************************************Shortlisting Commitee******************************************/
    /******************************************Interview Commitee******************************************/
    [IntegrationEvent(false, false)]
    procedure OnSendInterviewCommitteeForApproval(var InterviewCommittee: Record "Interviewing Committee")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelInterviewCommitteeApprovalRequest(var InterviewCommittee: Record "Interviewing Committee")
    begin
    end;

    procedure IsInterviewCommitteeWorkflowEnabled(var InterviewCommittee: Record "Interviewing Committee"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(InterviewCommittee, WorkflowEventHandling.RunWorkflowOnSendInterviewCommitteeForApprovalCode));
    end;

    procedure CheckInterviewCommitteeApprovalsWorkflowEnabled(var InterviewCommittee: Record "Interviewing Committee"): Boolean
    begin
        if not IsInterviewCommitteeWorkflowEnabled(InterviewCommittee) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;
    /******************************************Interview Commitee******************************************/
    /******************************************Training Need**********************************************/
    [IntegrationEvent(false, false)]
    procedure OnSendTrainingNeedForApproval(var TrainingNeed: Record "Training Need")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelTrainingNeedApprovalRequest(var TrainingNeed: Record "Training Need")
    begin
    end;

    procedure IsTrainingNeedWorkflowEnabled(var TrainingNeed: Record "Training Need"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(TrainingNeed, WorkflowEventHandling.RunWorkflowOnSendTrainingNeedForApprovalCode));
    end;

    procedure CheckTrainingNeedApprovalsWorkflowEnabled(var TrainingNeed: Record "Training Need"): Boolean
    begin
        if not IsTrainingNeedWorkflowEnabled(TrainingNeed) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;
    /******************************************Training Need**********************************************/
    /******************************************Group Training**********************************************/
    [IntegrationEvent(false, false)]
    procedure OnSendGroupTrainingForApproval(var GroupTraining: Record "Group Training Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelGroupTrainingApprovalRequest(var GroupTraining: Record "Group Training Header")
    begin
    end;

    procedure IsGroupTrainingWorkflowEnabled(var GroupTraining: Record "Group Training Header"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(GroupTraining, WorkflowEventHandling.RunWorkflowOnSendGroupTrainingForApprovalCode));
    end;

    procedure CheckGroupTrainingApprovalsWorkflowEnabled(var GroupTraining: Record "Group Training Header"): Boolean
    begin
        if not IsGroupTrainingWorkflowEnabled(GroupTraining) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;
    /******************************************Group Training**********************************************/
    /******************************************Recruitment Plan**********************************************/
    [IntegrationEvent(false, false)]
    procedure OnSendRecruitmentPlanForApproval(var RecruitmentPlan: Record "Recruitment Plan")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelRecruitmentPlanApprovalRequest(var RecruitmentPlan: Record "Recruitment Plan")
    begin
    end;

    procedure IsRecruitmentPlanWorkflowEnabled(var RecruitmentPlan: Record "Recruitment Plan"): Boolean
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(RecruitmentPlan, WorkflowEventHandling.RunWorkflowOnSendRecruitmentPlanForApprovalCode));
    end;

    procedure CheckRecruitmentPlanApprovalsWorkflowEnabled(var RecruitmentPlan: Record "Recruitment Plan"): Boolean
    begin
        if not IsRecruitmentPlanWorkflowEnabled(RecruitmentPlan) then
            Error(NoWorkflowEnabledErr);

        exit(true);
    end;
    /******************************************Recruitment Plan**********************************************/
    //#region PopulateApprovalEntryArgument
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', true, true)]
    local procedure FnClearSender(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry")
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApprovalEntryArgument."Document No.");
        ApprovalEntry.SetRange("Approval Type", ApprovalEntryArgument."Approval Type"::"Workflow User Group");
        ApprovalEntry.SetRange("Record ID to Approve", ApprovalEntryArgument."Record ID to Approve");
        ApprovalEntry.SetRange("Approver ID", ApprovalEntryArgument."Sender ID");
        if ApprovalEntry.FindFirst() then
            ApprovalEntry.Delete;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', true, true)]
    local procedure PopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry")
    var
        Customer: Record Customer;
        GenJournalBatch: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        IncomingDocument: Record "Incoming Document";
        ApprovalAmount: Decimal;
        ApprovalAmountLCY: Decimal;
        HRJobs: Record "HR Jobs";
        EmployeeChangeRequest: Record "Employee Change Request";
        leaveApp: Record "Leave Application";
        LeavePlanner: Record "Leave Plan";
        LeaveRecall: Record "Leave Recall";
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
        AppraisalHeader: Record "Appraisal Header";
        JobRequisition: Record "Job Requisition";
        TrainingApp: Record "Training Application";
        Employee: Record Employee;
        EmployeeExit: Record "Employee Exit";
        RequestHeader: Record "Request Header";
        PayrollPeriod: Record "Payroll Periods";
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
                    ApprovalEntryArgument."Document No." := Format(HRJobs."Job ID");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Hr Job";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Employee Change Request":
                begin
                    RecRef.SetTable(EmployeeChangeRequest);
                    case EmployeeChangeRequest."Nature of Change" of
                        EmployeeChangeRequest."Nature of Change"::"Contract Renewal":
                            ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Contract Renewal";
                        EmployeeChangeRequest."Nature of Change"::"New Contract":
                            begin
                                ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"New Contract";
                            end;
                        else
                            ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Change Request";
                    end;
                    ApprovalEntryArgument."Document No." := Format(EmployeeChangeRequest."No.");
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Leave Application":
                begin
                    RecRef.SetTable(leaveApp);
                    ApprovalEntryArgument."Document No." := Format(leaveApp."Application No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Leave Application";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Payroll Periods":
                begin
                    RecRef.SetTable(PayrollPeriod);
                    ApprovalEntryArgument."Document No." := Format(PayrollPeriod."Start Date");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Payroll;
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Leave Recall":
                begin
                    RecRef.SetTable(LeaveRecall);
                    ApprovalEntryArgument."Document No." := Format(LeaveRecall."Recall No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Leave Recall";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Leave Plan":
                begin
                    RecRef.SetTable(LeavePlanner);
                    ApprovalEntryArgument."Document No." := Format(LeavePlanner."Plan No.");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Leave Plan";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Employee Overtime Application":
                begin
                    RecRef.SetTable(EmployeeOvertimeApplication);
                    ApprovalEntryArgument."Document No." := Format(EmployeeOvertimeApplication."No.");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Overtime Application";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Job Requisition":
                begin
                    RecRef.SetTable(JobRequisition);
                    ApprovalEntryArgument."Document No." := Format(JobRequisition."Requisition No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Job Requisition";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Training Application":
                begin
                    RecRef.SetTable(TrainingApp);
                    ApprovalEntryArgument."Document No." := Format(TrainingApp."Application No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Training Application";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Employee Exit":
                begin
                    RecRef.SetTable(EmployeeExit);
                    ApprovalEntryArgument."Document No." := Format(EmployeeExit."Exit No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Employee Exit";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::Employee:
                begin
                    RecRef.SetTable(Employee);
                    ApprovalEntryArgument."Document No." := Employee."No.";
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Employee;
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Request Header":
                begin
                    RecRef.SetTable(RequestHeader);
                    case RequestHeader."Request Type" of
                        RequestHeader."Request Type"::"Salary Advance":
                            begin
                                ApprovalEntryArgument."Document No." := Format(RequestHeader."No.");
                                ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Salary Advance";
                                ApprovalEntryArgument."Current Round" := true;
                            end;
                        RequestHeader."Request Type"::"Staff_Board Allowance":
                            begin
                                ApprovalEntryArgument."Document No." := Format(RequestHeader."No.");
                                ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Staff-Board Allowance";
                                ApprovalEntryArgument."Current Round" := true;
                            end
                        else begin
                            ApprovalEntryArgument."Document No." := Format(RequestHeader."No.");
                            //ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Request Header";
                            ApprovalEntryArgument."Current Round" := true;
                        end;
                    end;
                end;
            DATABASE::"Committee Header":
                begin
                    RecRef.SetTable(CommitteeHeader);
                    ApprovalEntryArgument."Document No." := Format(CommitteeHeader."No.");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Committee;
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Shortlisting Committee":
                begin
                    RecRef.SetTable(ShortlistingCommittee);
                    ApprovalEntryArgument."Document No." := Format(ShortlistingCommittee.No);
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Shortlisting Committee";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Interviewing Committee":
                begin
                    RecRef.SetTable(InterviewingCommittee);
                    ApprovalEntryArgument."Document No." := Format(InterviewingCommittee."No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Interviewing Committee";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Training Need":
                begin
                    RecRef.SetTable(TrainingNeed);
                    ApprovalEntryArgument."Document No." := Format(TrainingNeed."Document No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Training Need";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            DATABASE::"Group Training Header":
                begin
                    RecRef.SetTable(GroupTraining);
                    ApprovalEntryArgument."Document No." := Format(GroupTraining."Group Training No");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Group Training";
                    ApprovalEntryArgument."Current Round" := true;
                end;
            Database::"Recruitment Plan":
                begin
                    RecRef.SetTable(RecruitmentPlan);
                    ApprovalEntryArgument."Document No." := Format(RecruitmentPlan."Budget Code");
                    ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Recruitment Plan";
                    ApprovalEntryArgument."Current Round" := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', true, true)]
    local procedure SetStatusToPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    var
        HRJobs: Record "HR Jobs";
        EmployeeChangeRequest: Record "Employee Change Request";
        leaveApp: Record "Leave Application";
        LeavePlan: Record "Leave Plan";
        LeaveRecall: Record "Leave Recall";
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
        AppraisalHeader: Record "Appraisal Header";
        JobRequisition: Record "Job Requisition";
        TrainingApp: Record "Training Application";
        EmployeeExit: Record "Employee Exit";
        RequestHeader: Record "Request Header";
        PayrollPeriods: Record "Payroll Periods";
        Employee: Record Employee;
        CommitteeHeader: Record "Committee Header";
        ShortlistingCommittee: Record "Shortlisting Committee";
        InterviewingCommittee: Record "Interviewing Committee";
        TrainingNeed: Record "Training Need";
        GroupTraining: Record "Group Training Header";
        RecruitmentPlan: Record "Recruitment Plan";
    begin
        RecRef.GetTable(Variant);
        case RecRef.Number of
            DATABASE::"HR Jobs":
                begin
                    RecRef.SetTable(HRJobs);
                    HRJobs.Validate(Status, HRJobs.Status::"Pending Approval");
                    HRJobs.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Employee":
                begin
                    RecRef.SetTable(Employee);
                    Employee.Validate(status, Employee.Status::Inactive);
                    Employee.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Payroll Periods":
                begin
                    RecRef.SetTable(PayrollPeriods);
                    PayrollPeriods.Validate(Status, PayrollPeriods.Status::"Pending Approval");
                    PayrollPeriods.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Employee Change Request":
                begin
                    RecRef.SetTable(EmployeeChangeRequest);
                    EmployeeChangeRequest.Validate("Approval status", EmployeeChangeRequest."Approval status"::"Pending Approval");
                    EmployeeChangeRequest.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Leave Application":
                begin
                    RecRef.SetTable(leaveApp);
                    leaveApp.Validate(Status, leaveApp.Status::"Pending Approval");
                    leaveApp.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Leave Plan":
                begin
                    RecRef.SetTable(LeavePlan);
                    LeavePlan.Validate(Status, LeavePlan.Status::"Pending Approval");
                    LeavePlan.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Leave Recall":
                begin
                    RecRef.SetTable(LeaveRecall);
                    LeaveRecall.Validate(Status, LeaveRecall.Status::"Pending Approval");
                    LeaveRecall.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Employee Overtime Application":
                begin
                    RecRef.SetTable(EmployeeOvertimeApplication);
                    EmployeeOvertimeApplication.Validate(Status, EmployeeOvertimeApplication.Status::"Pending Approval");
                    EmployeeOvertimeApplication.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Job Requisition":
                begin
                    RecRef.SetTable(JobRequisition);
                    JobRequisition.Validate(Status, JobRequisition.Status::"Pending Approval");
                    JobRequisition.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Employee Exit":
                begin
                    RecRef.SetTable(EmployeeExit);
                    EmployeeExit.Validate(Status, EmployeeExit.Status::"Pending Approval");
                    EmployeeExit.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Request Header":
                begin
                    RecRef.SetTable(RequestHeader);
                    RequestHeader.Validate(Status, RequestHeader.Status::"Pending Approval");
                    RequestHeader.Modify(true);
                    IsHandled := true;
                end;
            Database::"Training Application":
                begin
                    RecRef.SetTable(TrainingApp);
                    TrainingApp.Validate(Status, TrainingApp.Status::"Pending Approval");
                    TrainingApp.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Committee Header":
                begin
                    RecRef.SetTable(CommitteeHeader);
                    CommitteeHeader.Validate("Approval Status", CommitteeHeader."Approval Status"::"Pending Approval");
                    CommitteeHeader.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Shortlisting Committee":
                begin
                    RecRef.SetTable(ShortlistingCommittee);
                    ShortlistingCommittee.Validate("Approval Status", ShortlistingCommittee."Approval Status"::"Pending Approval");
                    ShortlistingCommittee.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Interviewing Committee":
                begin
                    RecRef.SetTable(InterviewingCommittee);
                    InterviewingCommittee.Validate("Approval Status", InterviewingCommittee."Approval Status"::"Pending Approval");
                    InterviewingCommittee.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Training Need":
                begin
                    RecRef.SetTable(TrainingNeed);
                    TrainingNeed.Validate(Status, TrainingNeed.Status::"Pending Approval");
                    TrainingNeed.Modify(true);
                    IsHandled := true;
                end;
            DATABASE::"Group Training Header":
                begin
                    RecRef.SetTable(GroupTraining);
                    GroupTraining.Validate(Status, GroupTraining.Status::"Pending Approval");
                    GroupTraining.Modify(true);
                    IsHandled := true;
                end;
            Database::"Recruitment Plan":
                begin
                    RecRef.SetTable(RecruitmentPlan);
                    RecruitmentPlan.Validate("Approval Status", RecruitmentPlan."Approval Status"::"Pending Approval");
                    RecruitmentPlan.Modify(true);
                    IsHandled := true;
                end;
        end;
    end;

    procedure CheckCommentBeforeRejecting(RecordID: RecordID; DocNo: Code[20])
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Table ID", RecordID.TableNo);
        ApprovalEntry.SetRange("Document No.", DocNo);
        ApprovalEntry.SetRange("Approver ID", UserId);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange(Comment, false);
        if ApprovalEntry.FindFirst() then
            Error('Please comment first before rejecting');
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', false, false)]
    procedure FnflagOtherApprovals(var ApprovalEntry: Record "Approval Entry")
    var
        Approvers: Integer;
        Approved: Integer;
        ApprovalVar: Record "Approval Entry";
        ApprovalEntry2: Record "Approval Entry";
        ApprovalEntry3: Record "Approval Entry";
        NextSequence: Integer;
    begin
        Clear(ApprovalVar);
        NextSequence := 0;
        if ApprovalEntry."Approval Type" = ApprovalEntry."Approval Type"::"Workflow User Group" then begin
            ApprovalVar.Reset();
            ApprovalVar.SETRANGE("Document No.", ApprovalEntry."Document No.");
            ApprovalVar.SETRANGE("Record ID to Approve", ApprovalEntry."Record ID to Approve");
            ApprovalVar.SETRANGE("Sequence No.", ApprovalEntry."Sequence No.");
            ApprovalVar.SetFilter("Approver ID", '<>%1', ApprovalEntry."Approver ID");
            if ApprovalVar.FindFirst() then
                ApprovalVar.DeleteAll(true);
            NextSequence := ApprovalEntry."Sequence No." + 1;
            ApprovalEntry2.Reset();
            ApprovalEntry2.SETRANGE("Document No.", ApprovalEntry."Document No.");
            ApprovalEntry2.SETRANGE("Sequence No.", NextSequence);
            ApprovalEntry2.SetFilter(Status, '=%1&=%2', ApprovalEntry2.Status::Created, ApprovalEntry2.Status::" ");
            if ApprovalEntry2.FINDSET() then begin
                repeat
                    ApprovalEntry2.VALIDATE(Status, ApprovalEntry2.Status::Open);
                    ApprovalEntry2.MODIFY;
                until ApprovalEntry2.NEXT() = 0;
            end;

            //Commented by  Kelly, does double approval
            // ApprovalEntry3.Reset();
            // ApprovalEntry3.SETRANGE("Document No.", ApprovalEntry."Document No.");
            // //ApprovalEntry3.SETRANGE("Sequence No.", ApprovalEntry."Sequence No." + 2);
            // ApprovalEntry3.SetFilter(Status, '%1|%2', ApprovalEntry3.Status::Open, ApprovalEntry3.Status::Created);
            // if not ApprovalEntry3.FindSet() then begin
            //     ReleaseDocument(ApprovalEntry."Table ID", ApprovalEntry."Document No.", ApprovalEntry."Document Type");
            // end;
        end;
    end;

    local procedure ReleaseDocument(TableId: Integer; DocNo: Code[20]; DocType: Enum "Approval Document Type")
    var
        ReleaseCustomDocuments: Codeunit "Release Custom Documents";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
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
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        DateString: Date;
    begin
        case TableId of
            DATABASE::"Purchase Header":
                begin
                    PurchaseHeader.Get(DocType, DocNo);
                    ReleasePurchaseDocument.PerformManualCheckAndRelease(PurchaseHeader);
                end;
            DATABASE::"Sales Header":
                begin
                    SalesHeader.Get(DocType, DocNo);
                    ReleaseSalesDocument.PerformManualCheckAndRelease(SalesHeader);
                end;
            DATABASE::"HR Jobs":
                begin
                    HRJobs.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseHrJobs(HRJobs);
                end;
            DATABASE::"Employee Change Request":
                begin
                    EmployeeChangeRequest.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseEmployeeChangeRequest(EmployeeChangeRequest);
                end;
            DATABASE::"Leave Application":
                begin
                    LeaveApps.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseLeaveApplication(Leaveapps);
                end;
            DATABASE::"Leave Plan":
                begin
                    LeavePlan.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseLeavePlan(LeavePlan);
                end;
            DATABASE::"Leave Recall":
                begin
                    LeaveRecall.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseLeaveRecall(LeaveRecall);
                end;
            DATABASE::"Employee Overtime Application":
                begin
                    OvertimeApp.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseOvertimeApplication(OvertimeApp);
                end;
            DATABASE::"Job Requisition":
                begin
                    JobRequisition.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseJobRequsition(JobRequisition);
                end;
            DATABASE::"Employee Exit":
                begin
                    EmployeeExit.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseEmployeeExit(EmployeeExit);
                end;
            DATABASE::Employee:
                begin
                    Employee.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseEmployee(Employee);
                end;
            DATABASE::"Request Header":
                begin
                    RequestHeader.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseRequestHeader(RequestHeader);
                end;
            DATABASE::"Payroll Periods":
                begin
                    Evaluate(Datestring, DocNo);
                    PayrollPeriods.Get(DateString);
                    PayrollPeriods.Status := PayrollPeriods.Status::Approved;
                    PayrollPeriods.Modify();
                end;
            Database::"Training Application":
                begin
                    TrainingApp.Get(DocNo);
                    TrainingApp.Validate(Status, TrainingApp.Status::Approved);
                    TrainingApp.Modify(true);
                end;
            DATABASE::"Committee Header":
                begin
                    CommitteeHeader.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseCommittee(CommitteeHeader);
                end;
            DATABASE::"Shortlisting Committee":
                begin
                    ShortlistingCommittee.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseShortlistingCommittee(ShortlistingCommittee);
                end;
            DATABASE::"Interviewing Committee":
                begin
                    InterviewingCommittee.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseInterviewingCommittee(InterviewingCommittee);
                end;
            DATABASE::"Training Need":
                begin
                    TrainingNeed.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseTrainingNeed(TrainingNeed);
                end;
            DATABASE::"Group Training Header":
                begin
                    GroupTraining.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseGroupTraining(GroupTraining);
                end;
            Database::"Recruitment Plan":
                begin
                    RecruitmentPlan.Get(DocNo);
                    ReleaseCustomDocuments.IanPerformManualReleaseRecruitmentPlan(RecruitmentPlan);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Approval Entry", 'OnAfterGetRecordDetails', '', true, true)]
    procedure ianGetApprovalDetails(RecRef: RecordRef; ChangeRecordDetails: Text; var Details: Text)
    var
        RequestHeader: record "Request Header";
        leaveApplication: record "leave application";
        leaveRecall: record "leave Recall";
        EmployeeOvertimeApplication: record "Employee Overtime Application";
        EmployeeExit: Record "Employee Exit";
        TrainingApplication: Record "Training Application";
        JobRequisition: Record "Job requisition";
        RequisitionDonors: Record "Requisition Donors";
        EmployeeChangeRequest: record "Employee Change Request";
        Grant: code[70];
        GrantEndDate: Date;
        HRTrainers: Record "HR Trainers";
        CommiteeHeader: Record "Committee Header";
        ShortlistingCommittee: Record "Shortlisting Committee";
        InterviewingCommittee: Record "Interviewing Committee";
        TrainingNeed: Record "Training Need";
        GroupTraining: Record "Group Training Header";
        RecruitmentPlan: Record "Recruitment Plan";
    begin
        case RecRef.Number of
            DATABASE::"Request Header":
                BEGIN
                    RecRef.SETTABLE(RequestHeader);
                    Details := STRSUBSTNO(
                        '%1 : %2 : %3', RequestHeader."Employee Name", RequestHeader."Purpose Code", RequestHeader."Amount Requested");
                END;
            DATABASE::"leave Application":
                BEGIN
                    RecRef.SETTABLE(leaveApplication);
                    IF leaveApplication."Nature of Application" IN [leaveApplication."Nature of Application"::"Leave Appliction"] THEN BEGIN
                        Details := STRSUBSTNO(
                                  'Type %1 : Start Date %2 : End Date %3 : Days applied %4 : for %5', leaveApplication."Leave Type Decription",
                                  leaveApplication."Start Date", leaveApplication."End Date", leaveApplication.Days, leaveApplication."Employee Name");
                    END;
                    IF leaveApplication."Nature of Application" IN [leaveApplication."Nature of Application"::"Leave Reimbursement"] THEN BEGIN
                        Details := STRSUBSTNO(
                                  'Type %1 : Days to reimburse %2 : For %5', leaveApplication."Leave Type Decription",
                                  leaveApplication."Days To Reimburse", leaveApplication."Employee Name");
                    END;
                END;
            DATABASE::"leave Recall":
                BEGIN
                    RecRef.SETTABLE(leaveRecall);
                    Details := STRSUBSTNO(
                             'Start Date %1 : End Date %2 : Days to Recall %3 : for %4', leaveRecall."Start Date", leaveApplication."End Date",
                             leaveRecall."Days To Recall", leaveRecall."Employee Name");
                END;
            DATABASE::"Employee Overtime Application":
                BEGIN
                    RecRef.SETTABLE(EmployeeOvertimeApplication);
                    EmployeeOvertimeApplication.CALCFIELDS("Hours Worked");
                    Details := STRSUBSTNO(
                             'Overtime application %1 : Hours %2 ', EmployeeOvertimeApplication."Employee Name", EmployeeOvertimeApplication."Hours Worked");
                END;
            DATABASE::"Employee Exit":
                BEGIN
                    RecRef.SETTABLE(EmployeeExit);
                    Details := STRSUBSTNO(
                             'Separation request for %1 : Date of Separation %2', EmployeeExit."Employee Name", FORMAT(EmployeeExit."Date of Exit"));
                END;
            DATABASE::"Training Application":
                BEGIN
                    RecRef.SETTABLE(TrainingApplication);
                    TrainingApplication.CALCFIELDS("Total Cost");
                    if HRTrainers.Get(TrainingApplication.Trainer) then;
                    //bb
                    Details := STRSUBSTNO(
                             'Training application for [%1] : start date [%2] : End date [%3] : Trainer [%4] : Training name [%5] : Total cost [%6]',
                             TrainingApplication."Employee Name", FORMAT(TrainingApplication."Start Date"), FORMAT(TrainingApplication."End Date"),
                             HRTrainers.Name, TrainingApplication."Training Title", FORMAT(TrainingApplication."CPD Approved Cost"));
                END;
            DATABASE::"Job Requisition":
                BEGIN
                    RecRef.SETTABLE(JobRequisition);
                    RequisitionDonors.Reset();
                    RequisitionDonors.SETRANGE("Requisition No", JobRequisition."Requisition No");
                    RequisitionDonors.SETFILTER("Donor Code", '<>%1', '');
                    IF RequisitionDonors.FindFirst() then BEGIN
                        Grant := RequisitionDonors."Donor Code";
                        GrantEndDate := RequisitionDonors."Grant End Date";
                    END;
                    Details := STRSUBSTNO(
                             'Employee requisition for %1 (%6): Requisition contract period %2 and end date is %3: Grant [%4] : By approving this request is a confirmation of space availability in %5',
                             JobRequisition."Job Description", FORMAT(JobRequisition."Contract Period"), FORMAT(JobRequisition."Start Date"), Grant, FORMAT(JobRequisition."Sitting Location"), JobRequisition."No Posts")
                END;
            DATABASE::"Employee Change Request":
                BEGIN
                    RecRef.SETTABLE(EmployeeChangeRequest);
                    IF EmployeeChangeRequest."Nature of Change" IN [EmployeeChangeRequest."Nature of Change"::"Contract Renewal"] THEN BEGIN
                        Details := STRSUBSTNO(
                                 'Contract renewal For Employee : %1 :%2', EmployeeChangeRequest."Employee Name", GetGrantLines(EmployeeChangeRequest));
                    END;
                    IF EmployeeChangeRequest."Nature of Change" IN [EmployeeChangeRequest."Nature of Change"::"Contract Change Condition"] THEN BEGIN
                        Details := STRSUBSTNO(
                                 'Contract change condition For Employee : %1 :%2', EmployeeChangeRequest."Employee Name", GetGrantLines(EmployeeChangeRequest));
                    END;
                    IF EmployeeChangeRequest."Nature of Change" IN [EmployeeChangeRequest."Nature of Change"::"Asset Assignment"] THEN BEGIN
                        Details := STRSUBSTNO(
                                 'Asset assignment For Employee : %1', EmployeeChangeRequest."Employee Name");
                    END;
                    IF NOT (EmployeeChangeRequest."Nature of Change" IN [EmployeeChangeRequest."Nature of Change"::"Asset Assignment",
                                                                          EmployeeChangeRequest."Nature of Change"::"Contract Renewal"]) THEN BEGIN
                        Details := STRSUBSTNO(
                                 'Change request on : %1 For : %2 :%3', FORMAT(EmployeeChangeRequest."Nature of Change"),
                                                                   FORMAT(EmployeeChangeRequest."Employee Name"), GetGrantLines(EmployeeChangeRequest));
                    END;
                END;
            DATABASE::"Committee Header":
                BEGIN
                    RecRef.SETTABLE(CommiteeHeader);
                    CommiteeHeader.CALCFIELDS("No. of Members");
                    Details := STRSUBSTNO(
                             'Committee %1 Role: %2  Members: %3', CommiteeHeader.Name, CommiteeHeader.Role, CommiteeHeader."No. of Members");
                END;
            DATABASE::"Shortlisting Committee":
                BEGIN
                    RecRef.SETTABLE(ShortlistingCommittee);
                    Details := STRSUBSTNO(
                             'Shortlisting Committee %1 : %2', ShortlistingCommittee."Requisition Purpose", ShortlistingCommittee."No. of Members");
                END;
            DATABASE::"Interviewing Committee":
                BEGIN
                    RecRef.SETTABLE(InterviewingCommittee);
                    Details := STRSUBSTNO(
                             'Interviewing Committee %1 : %2', InterviewingCommittee."Requisition Purpose", InterviewingCommittee."No. of Members");
                END;
            Database::"Training Need":
                begin
                    RecRef.SETTABLE(TrainingNeed);
                    Details := STRSUBSTNO(
                             'Training Need for %1 : %2 : -Start Date %3 End Date %4', TrainingNeed."Employee Name", TrainingNeed."Training Title", TrainingNeed."Expected Start Date", TrainingNeed."Expected End Date");
                end;
            DATABASE::"Group Training Header":
                begin
                    RecRef.SETTABLE(GroupTraining);
                    Details := STRSUBSTNO(
                             'Group Training %1 : Start Date %2 : End Date %3 ', GroupTraining."Training Title", GroupTraining."Expected Start Date", GroupTraining."Expected End Date");
                end;
            Database::"Recruitment Plan":
                begin
                    RecRef.SETTABLE(RecruitmentPlan);
                    Details := STRSUBSTNO(
                             'Recruitment Plan for FY %1 : Description %2', RecruitmentPlan."Budget Code", RecruitmentPlan.Description);
                end;
        end;
        //Message(Details);
    end;

    Procedure GetGrantLines(EmployeeChangeRequest: Record "Employee Change Request"): Text
    var
        ContractChangeLine: Record "Contract Change Lines";
        LineText: Text;
    begin
        LineText := '';
        ContractChangeLine.Reset();
        ContractChangeLine.SETRANGE("Change No", EmployeeChangeRequest."No.");
        ContractChangeLine.SetRange("Employee No", EmployeeChangeRequest."Employee No");
        ContractChangeLine.SetRange(Status, ContractChangeLine.Status::New);
        if ContractChangeLine.FindFirst() then begin
            LineText := ' Start Date: ' + FORMAT(ContractChangeLine."Contract Start Date") + ' End Date: ' + FORMAT(ContractChangeLine."Contract End Date");
        end;
        exit(LineText);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnBeforeApprovalEntryInsert', '', false, false)]
    local procedure OnBeforeApprovalEntryInsert(var ApprovalEntry: Record "Approval Entry"; ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepArgument: Record "Workflow Step Argument"; ApproverId: Code[50]; var IsHandled: Boolean)
    var
        UserSetup: Record "User Setup";
        HrSetup: Record "Human Resources Setup";
        Factory: Codeunit IanSoftFactory;
        NewUserId: Code[50];
        EmpNo: Code[20];
    begin
        //  ApprovalEntry.Validate("Approver ID");
        EmpNo := Factory.GetEmployeeNoFromTable(ApprovalEntry."Table ID", ApprovalEntry."Document No.");
        if EmpNo <> '' then begin
            NewUserId := Factory.GetUserId(EmpNo);
            ApprovalEntry."Sender ID" := NewUserId;
        end;
        ApprovalEntry.Validate("Approver No", GetEmployeeNo(ApproverId));


        // if ApprovalEntry."Approver ID" = UserId then
        //     IsHandled := true;
    end;


    local Procedure GetEmployeeNo("User Id": Code[50]): code[20]
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get("User Id") then
            exit(UserSetup."Employee No.");
    end;

    procedure HasApprovalEntries(RecordID: RecordID) Result: Boolean
    var
        ApprovalEntry: Record "Approval Entry";
        IsHandled: Boolean;
    begin
        ApprovalEntry.RESET();
        ApprovalEntry.SetRange("Table ID", RecordID.TableNo);
        ApprovalEntry.SetRange("Record ID to Approve", RecordID);
        ApprovalEntry.SetFilter(Status, '=%1|=%2|%3', ApprovalEntry.Status::Open, ApprovalEntry.Status::Created, ApprovalEntry.Status::Approved);
        // Initial check before performing an expensive query due to the "Related to Change" flow field.
        if ApprovalEntry.IsEmpty() then
            exit(true);
    end;

    [ErrorBehavior(ErrorBehavior::Collect)]
    Procedure Onbeforesendjobrequisitionforapproval(var JobRequisition: Record "Job Requisition")
    var
        ErrorContextElement: Codeunit "Error Context Element";
        ErrorMessageMgt: Codeunit "Error Message Management";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        i: Record Integer;
    begin
        // ErrorMessageMgt.Activate(ErrorMessageHandler);
        // ErrorMessageHandler.AppendTo()
        // ErrorMessageMgt.PushContext(ErrorContextElement, JobRequisition.RecordId, 0,  'Onbeforesendjobrequisitionforapproval');
        if JobRequisition."Role Description" = '' then
            Error(ErrorInfo.Create('Please enter the role description.'));
        if JobRequisition."Job Description" = '' then
            Error(ErrorInfo.Create('Please enter the job description.'));
        if JobRequisition."No Posts" <= 0 then
            Error(ErrorInfo.Create('Please enter the number of posts.'));
        if JobRequisition."Employment Category" = '' then
            Error(ErrorInfo.Create('Please select the employment category.'));
        if JobRequisition.Grade = '' then
            Error(ErrorInfo.Create('Please select the grade.'));
        if JobRequisition."Reference No" = '' then
            Error(ErrorInfo.Create('Please enter the reference number.'));
        if JobRequisition."Job Id" = '' then
            Error(ErrorInfo.Create('Please enter the job id.'));
        if JobRequisition."Requisition Days" = 0 then
            Error(ErrorInfo.Create('Please enter the number of days for the requisition.'));
        if JobRequisition."Start Date" = 0D then
            Error(ErrorInfo.Create('Please enter the requisition start date.'));
        if JobRequisition."End Date" = 0D then
            Error(ErrorInfo.Create('Please enter the requisition end date.'));
        if JobRequisition."Closing Time" = 0T then
            Error(ErrorInfo.Create('Please enter the closing time for the requisition.'));
        //  if ErrorMessageMgt.GetLastErrorID > 0 then
        //     ErrorMessageHandler.ShowErrors;
    end;
}

