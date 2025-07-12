codeunit 52203488 "Workflow Event Handling Ext"
{
    var
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
        WorkflowManagement: Codeunit "Workflow Management";
        CreateHrJobsApprovalTxt: Label 'An approval request for human resource job is created';
        CancelHrJobsApprovalTxt: Label 'An approval request for human resource job is cancelled';
        CreateEmployeeChangeRequestApprovalTxt: Label 'An approval request for Employee Change Request is created';
        CancelEmployeeChangeRequestApprovalTxt: Label 'An approval request for Employee Change Request is cancelled';
        CreateLeaveAppApprovalTxt: Label 'An approval request for Leave Application is created';
        CancelLeaveAppApprovalTxt: Label 'An approval request for Leave Application is cancelled';
        CreateLeaveplanApprovalTxt: Label 'An approval request for Leave Plan is created';
        CancelLeaveplanApprovalTxt: Label 'An approval request for Leave Plan is cancelled';
        CreateLeaveRecallApprovalTxt: Label 'An approval request for Leave Recall is created';
        CancelLeaveRecallApprovalTxt: Label 'An approval request for Leave Recall is cancelled';
        CreateOvertimeApprovalTxt: Label 'An approval request for employee overtime is created';
        CancelOvertimeApprovalTxt: Label 'An approval request for employee overtime is cancelled';
        CreateAppraisalGoalApprovalTxt: Label 'An approval request for Appraisal Goals is created';
        CancelAppraisalGoalApprovalTxt: Label 'An approval request for Appraisal Goals is cancelled';
        CreateJobRequisitionApprovalTxt: Label 'An approval request for Job Requisition  is created';
        CancelJobRequisitionApprovalTxt: Label 'An approval request for Job Requisition is cancelled';
        CreateTrainingApplicationApprovalTxt: Label 'An approval request for Training Application  is created';
        CancelTrainingApplicationApprovalTxt: Label 'An approval request for Training Application is cancelled';
        CreateRequestHeaderApprovalTxt: Label 'An approval request for Request Header  is created';
        CancelRequestHeaderApprovalTxt: Label 'An approval request for Request Header is cancelled';
        CreatePaymentVoucherApprovalTxt: Label 'An approval request for Payment Voucher is created';
        CancelPaymentVoucherApprovalTxt: Label 'An approval request for Payment Voucher is cancelled';
        CreateProcurementPlanTxt: Label 'An approval request for Procurement Plan is created';
        CancelProcurementPlanTxt: Label 'An approval request for Procurement Plan is cancelled';
        CreateSupplierApplicationPlanTxt: Label 'An approval request for Supplier Application is created';
        CancelSupplierApplicationTxt: Label 'An approval request for Supplier Application is cancelled';
        CreateRequisitionHeaderTxt: Label 'An approval request for Requisition Header is created';
        CancelRequisitionHeaderTxt: Label 'An approval request for Requisition Header is cancelled';
        CreateProcurementRequestTxt: Label 'An approval request for Procurement Request is created';
        CancelProcurementRequestTxt: Label 'An approval request for Procurement Request is cancelled';
        CreateBudgetPreparationTxt: Label 'An approval request for Budget Preparation Request is created';
        CancelBudgetPreparationTxt: Label 'An approval request for Budget Preparation Request is cancelled';
        CreateBudgetReallocationTxt: Label 'An approval request for Budget Reallocation Request is created';
        CancelBudgetReallocationTxt: Label 'An approval request for Budget Reallocation Request is cancelled';
        CreateDisposalRequestTxt: Label 'An approval request for Disposal Request Request is created';
        CancelDisposalRequestTxt: Label 'An approval request for Disposal Request Request is cancelled';
        CreateEmployeeExitTxt: Label 'An approval request for Employee Exit Request is created';
        CancelEmployeeExitTxt: Label 'An approval request for Employee Exit Request is cancelled';
        CreateBudgetAdjustmentTxt: Label 'An approval request for Budget Adjustment Request is created';
        CancelBudgetAdjustmentTxt: Label 'An approval request for Budget Adjustment Request is cancelled';
        CreateEmployeeTxt: Label 'An approval request for employee creation is created';
        CancelEmployeeTxt: Label 'An approval request for employee creation is cancelled';
        CreateInspectionTxt: Label 'An approval request for Inspection creation is created';
        CancelInspectionTxt: Label 'An approval request for Inspection creation is cancelled';
        CreateSAppraisalTxt: Label 'An approval request for Supplier Appraisal creation is created';
        CancelSAppraisalTxt: Label 'An approval request for Supplier Appraisal creation is cancelled';
        CreateSupplierActivationTxt: Label 'An approval request for Supplier Activation has been created';
        CancelSupplierActivationTxt: Label 'An approval request for Supplier Activation has been cancelled';
        CreateConProcPlanTxt: Label 'An approval request for Consolidated Procurement Plan has been created';
        CancelConProcPlanTxt: Label 'An approval request for Consolidated Procurement Plan has been cancelled';
        CreateItemJournalTxt: Label 'An approval request for Item Journal has been created';
        CancelItemJournalTxt: Label 'An approval request for Item Journal has been cancelled';
        CreateContractTxt: Label 'An approval request for contract has been created';
        CancelContractTxt: Label 'An approval request for contract has been cancelled';
        CancelFTTxt: Label 'An approval request for Fa Transfer has been cancelled';
        CreateFTTxt: Label 'An approval request for Fa Transfer has been created';
        CancelBRecTxt: Label 'An approval request for Reconciliation has been cancelled';
        CreateBRecTxt: Label 'An approval request for Reconciliation has been created';

        CreateVBookingRequisitionTxt: Label 'An approval request for Vehicle Booking is created';
        CancelVBookingRequisitionTxt: Label 'An approval request for Vehicle Booking is cancelled';
        CreateVRepairRequisitionTxt: Label 'An approval request for Vehicle Repair is created';
        CancelVRepairRequisitionTxt: Label 'An approval request for Vehicle Repair is cancelled';

        CreatePayrollApprovalTxt: Label 'An approval request for Payroll is created';
        CancelPayrollApprovalTxt: Label 'An approval request for Payroll is cancelled';
        CreateCommitteeApprovalTxt: Label 'An approval request for Committee is created';
        CancelCommitteeApprovalTxt: Label 'An approval request for Committee is cancelled';
        CreateShortlistingCommitteeApprovalTxt: Label 'An approval request for Shortlisting Committee is created';
        CancelShortlistingCommitteeApprovalTxt: Label 'An approval request for Shortlisting Committee is cancelled';
        CreateInterviewCommitteeApprovalTxt: Label 'An approval request for Interview Committee is created';
        CancelInterviewCommitteeApprovalTxt: Label 'An approval request for Interview Committee is cancelled';
        CreateTrainingNeedApprovalTxt: Label 'An approval request for Training Need is created';
        CancelTrainingNeedApprovalTxt: Label 'An approval request for Training Need is cancelled';
        CreateGroupTrainingApprovalTxt: Label 'An approval request for Group Training is created';
        CancelGroupTrainingApprovalTxt: Label 'An approval request for Group Training is cancelled';
        CreateRecruitmentPlanApprovalTxt: Label 'An approval request for Recruitment Plan is created';
        CancelRecruitmentPlanApprovalTxt: Label 'An approval request for Recruitment Plan is cancelled';
    local procedure "******************Hr Jobs*********************"()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendHrJobsForApproval', '', false, false)]


    procedure RunWorkflowOnSendHrJobsForApproval(var HrJobs: Record "HR Jobs")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendHrJobsForApprovalCode, HrJobs);
    end;

    procedure RunWorkflowOnSendHrJobsForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendHrJobsForApproval'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelHrJobsApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelHrJobsApprovalRequest(var HrJobs: Record "HR Jobs")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelHrJobsApprovalRequestCode, HrJobs);
    end;

    procedure RunWorkflowOnCancelHrJobsApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelHrJobsApprovalRequest'));
    end;

    local procedure "******************Payroll Periods*********************"()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendPayrollForApproval', '', false, false)]


    procedure RunWorkflowOnSendPayrollForApproval(var PayrollPeriod: Record "Payroll Periods")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendPayrollForApprovalCode, Payrollperiod);
    end;

    procedure RunWorkflowOnSendPayrollForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendPayrollForApproval'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelPayrollApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelPayrollApprovalRequest(var PayrollPeriod: Record "Payroll Periods")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelPayrollApprovalRequestCode, PayrollPeriod);
    end;

    procedure RunWorkflowOnCancelPayrollApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelPayrollApprovalRequest'));
    end;

    local procedure "******************Employee Change Request*********************"()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendEmployeeChangeRequestForApproval', '', false, false)]


    procedure RunWorkflowOnSendEmployeeChangeRequestForApproval(var EmployeeChangeRequest: Record "Employee Change Request")
    begin
        OnBeforesendEmployeeChangeRequestForApproval(EmployeeChangeRequest);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendEmployeeChangeRequestForApprovalCode, EmployeeChangeRequest);
    end;

    procedure RunWorkflowOnSendEmployeeChangeRequestForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendEmployeeChangeRequestForApproval'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelEmployeeChangeRequestApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelEmployeeChangeRequestApprovalRequest(var EmployeeChangeRequest: Record "Employee Change Request")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelEmployeeChangeRequestApprovalRequestCode, EmployeeChangeRequest);
    end;

    procedure RunWorkflowOnCancelEmployeeChangeRequestApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelEmployeeChangeRequestApprovalRequest'));
    end;
    
    [IntegrationEvent(false, false)]
    local procedure OnBeforesendEmployeeChangeRequestForApproval(var EmployeeChangeRequest: Record "Employee Change Request")
    begin

    end;

    local procedure "*******************Leave Application****************"()
    begin
    end;

    [Scope('Cloud')]
    procedure RunWorkflowOnSendLeaveAppForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendLeaveAppForApproval'));
    end;

    procedure RunWorkflowOnCancelLeaveAppApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelLeaveAppApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendLeaveAppForApproval', '', false, false)]


    procedure RunWorkflowOnSendLeaveAppForApproval(var LeaveApp: Record "Leave Application")
    begin
        OnBeforesendLeaveAppForApproval(LeaveApp);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendLeaveAppForApprovalCode, LeaveApp);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelLeaveAppApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelLeaveAppApprovalRequest(var LeaveApp: Record "Leave Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelLeaveAppApprovalRequestCode, LeaveApp);
    end;
    [IntegrationEvent(false, false)]
    Procedure OnbeforesendLeaveAppForApproval(var LeaveApp: Record "Leave Application")
    begin

    end;

    local procedure "*******************Leave Plan****************"()
    begin
    end;

    procedure RunWorkflowOnSendLeavePlanForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendLeavePlanForApproval'));
    end;

    procedure RunWorkflowOnCancelLeavePlanApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelLeavePlanApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendLeavePlanForApproval', '', false, false)]


    procedure RunWorkflowOnSendLeavePlanForApproval(var LeavePlan: Record "Leave Plan")
    begin
        OnbeforeSendLeavePlanForApproval(LeavePlan);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendLeavePlanForApprovalCode, LeavePlan);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelLeavePlanApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelLeavePlanApprovalRequest(var LeavePlan: Record "Leave Plan")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelLeavePlanApprovalRequestCode, LeavePlan);
    end;
    [IntegrationEvent(false, false)]
    procedure OnbeforeSendLeavePlanForApproval(var LeavePlan: Record "Leave Plan")
    begin

    end;

    local procedure "*******************Leave Recall****************"()
    begin
    end;

    procedure RunWorkflowOnSendLeaveRecallForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendLeaveRecallForApproval'));
    end;

    procedure RunWorkflowOnCancelLeaveRecallApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelLeaveRecallApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendLeaveRecallForApproval', '', false, false)]


    procedure RunWorkflowOnSendLeaveRecallForApproval(var LeaveRecall: Record "Leave Recall")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendLeaveRecallForApprovalCode, LeaveRecall);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelLeaveRecallApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelLeaveRecallApprovalRequest(var LeaveRecall: Record "Leave Recall")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelLeaveRecallApprovalRequestCode, LeaveRecall);
    end;

    local procedure "*******************OvertimeApplication****************"()
    begin
    end;

    procedure RunWorkflowOnOvertimeApplicationForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendOvertimeApplicationForApproval'));
    end;

    procedure RunWorkflowOnCancelOvertimeApplicationApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelOvertimeApplicationApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendOvertimeApplicationForApproval', '', false, false)]


    procedure RunWorkflowOnSendOvertimeApplicationForApproval(var OvertimeApp: Record "Employee Overtime Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnOvertimeApplicationForApprovalCode, OvertimeApp);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelOvertimeApplicationApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelOvertimeApplicationApprovalRequest(var OvertimeApp: Record "Employee Overtime Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelOvertimeApplicationApprovalRequestCode, OvertimeApp);
    end;

    local procedure "*******************AppraisalGoals****************"()
    begin
    end;

    procedure RunWorkflowOnSendAppraisalGoalsForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendAppraisalGoalsForApproval'));
    end;

    procedure RunWorkflowOnCancelAppraisalGoalsApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelAppraisalGoalsApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendAppraisalGoalsForApproval', '', false, false)]


    procedure RunWorkflowOnSendAppraisalGoalsForApproval(var AppraisalHeader: Record "Appraisal Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendAppraisalGoalsForApprovalCode, AppraisalHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelAppraisalGoalsApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelAppraisalGoalsApprovalRequest(var AppraisalHeader: Record "Appraisal Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelAppraisalGoalsApprovalRequestCode, AppraisalHeader);
    end;

    local procedure "*******************Hr Job Requsition****************"()
    begin
    end;

    procedure RunWorkflowOnSendJobRequisitionForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendJobRequisitionForApproval'));
    end;

    procedure RunWorkflowOnCancelJobRequisitionApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelJobRequisitionApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendJobRequisitionForApproval', '', false, false)]


    procedure RunWorkflowOnSendJobRequisitionForApproval(var JobRequisition: Record "Job Requisition")
    var
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
    begin
        ApprovalsMgmtExt.Onbeforesendjobrequisitionforapproval(JobRequisition);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendJobRequisitionForApprovalCode, JobRequisition);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelJobRequisitionApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelJobRequisitionApprovalRequest(var JobRequisition: Record "Job Requisition")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelJobRequisitionApprovalRequestCode, JobRequisition);
    end;

    local procedure "*******************Hr Training Application****************"()
    begin
    end;

    procedure RunWorkflowOnSendTrainingApplicationForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendTrainingApplicationForApproval'));
    end;

    procedure RunWorkflowOnCancelTrainingApplicationApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelTrainingApplicationApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendTrainingApplicationForApproval', '', false, false)]


    procedure RunWorkflowOnSendTrainingApplicationForApproval(var TrainingApp: Record "Training Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendTrainingApplicationForApprovalCode, TrainingApp);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelTrainingApplicationApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelTrainingApplicationApprovalRequest(var TrainingApp: Record "Training Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelTrainingApplicationApprovalRequestCode, TrainingApp);
    end;

    local procedure "*******************Employee Exit****************"()
    begin
    end;

    procedure RunWorkflowOnSendEmployeeExitForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendEmployeeExitForApproval'));
    end;

    procedure RunWorkflowOnCancelEmployeeExitApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelEmployeeExitApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendEmployeeExitForApproval', '', false, false)]


    procedure RunWorkflowOnSendEmployeeExitForApproval(var EmployeeExit: Record "Employee Exit")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendEmployeeExitForApprovalCode, EmployeeExit);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelEmployeeExitApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelEmployeeExitApprovalRequest(var EmployeeExit: Record "Employee Exit")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelEmployeeExitApprovalRequestCode, EmployeeExit);
    end;

    local procedure "*******************Employee****************"()
    begin
    end;

    procedure RunWorkflowOnSendEmployeeForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendEmployeeForApproval'));
    end;

    procedure RunWorkflowOnCancelEmployeeApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelEmployeeApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendEmployeeForApproval', '', false, false)]


    procedure RunWorkflowOnSendEmployeeForApproval(var Employee: Record Employee)
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendEmployeeForApprovalCode, Employee);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelEmployeeApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelEmployeeApprovalRequest(var Employee: Record Employee)
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelEmployeeApprovalRequestCode, Employee);
    end;

    local procedure "*******************Request Header****************"()
    begin
    end;

    procedure RunWorkflowOnSendRequestHeaderForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendRequestHeaderForApproval'));
    end;

    procedure RunWorkflowOnCancelRequestHeaderApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelRequestHeaderApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendRequestHeaderForApproval', '', false, false)]


    procedure RunWorkflowOnSendRequestHeaderForApproval(var RequestHeader: Record "Request Header")
    begin
        OnBeforesendRequestHeaderForApproval(RequestHeader);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendRequestHeaderForApprovalCode, RequestHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelRequestHeaderApprovalRequest', '', false, false)]


    procedure RunWorkflowOnCancelRequestHeaderApprovalRequest(var RequestHeader: Record "Request Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelRequestHeaderApprovalRequestCode, RequestHeader);
    end;
    [IntegrationEvent(false, false)]
    procedure OnBeforesendRequestHeaderForApproval(var RequestHeader: Record "Request Header")
    begin

    end;
    /*************************************Committee**********************************/
    procedure RunWorkflowOnSendCommitteeForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendCommitteeForApproval'));
    end;
    procedure RunWorkflowOnCancelCommitteeApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelCommitteeApprovalRequest'));
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendCommitteeForApproval', '', false, false)]
    procedure RunWorkflowOnSendCommitteeForApproval(var Committee: Record "Committee Header")
    begin
        OnBeforesendCommitteeForApproval(Committee);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendCommitteeForApprovalCode, Committee);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelCommitteeApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelCommitteeApprovalRequest(var Committee: Record "Committee Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelCommitteeApprovalRequestCode, Committee);
    end;
    [IntegrationEvent(false, false)]
    procedure OnBeforesendCommitteeForApproval(var Committee: Record "Committee Header")
    begin

    end;
    /*************************************Committee**********************************/
    /*************************************Shortlisting Comitee**********************************/
    procedure RunWorkflowOnSendShortlistingCommitteeForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendShortlistingCommitteeForApproval'));
    end;
    procedure RunWorkflowOnCancelShortlistingCommitteeApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelShortlistingCommitteeApprovalRequest'));
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendShortlistingCommitteeForApproval', '', false, false)]
    procedure RunWorkflowOnSendShortlistingCommitteeForApproval(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
        OnbeforeSendShortlistingCommitteeForApproval(ShortlistingCommittee);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendShortlistingCommitteeForApprovalCode, ShortlistingCommittee);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelShortlistingCommitteeApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelShortlistingCommitteeApprovalRequest(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelShortlistingCommitteeApprovalRequestCode, ShortlistingCommittee);
    end;
    [IntegrationEvent(false, false)]
    local procedure OnbeforeSendShortlistingCommitteeForApproval(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin

    end;
    
    /*************************************Shortlisting Comitee**********************************/
    /*************************************Interview Comitee**********************************/
    procedure RunWorkflowOnSendInterviewCommitteeForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendInterviewCommitteeForApproval'));
    end;
    procedure RunWorkflowOnCancelInterviewCommitteeApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelInterviewCommitteeApprovalRequest'));
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendInterviewCommitteeForApproval', '', false, false)]
    procedure RunWorkflowOnSendInterviewCommitteeForApproval(var InterviewCommittee: Record "Interviewing Committee")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendInterviewCommitteeForApprovalCode, InterviewCommittee);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelInterviewCommitteeApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelInterviewCommitteeApprovalRequest(var InterviewCommittee: Record "Interviewing Committee")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelInterviewCommitteeApprovalRequestCode, InterviewCommittee);
    end;
    [IntegrationEvent(false, false)]
    local procedure OnBeforesendInterviewCommitteeForApproval(var InterviewCommittee: Record "Interviewing Committee")
    begin

    end;
    /*************************************Interview Comitee**********************************/
    /*************************************Training Need**********************************/
    procedure RunWorkflowOnSendTrainingNeedForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendTrainingNeedForApproval'));
    end;
    procedure RunWorkflowOnCancelTrainingNeedApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelTrainingNeedApprovalRequest'));
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendTrainingNeedForApproval', '', false, false)]
    procedure RunWorkflowOnSendTrainingNeedForApproval(var TrainingNeed: Record "Training Need")
    begin
        OnBeforesendTrainingNeedForApproval(TrainingNeed);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendTrainingNeedForApprovalCode, TrainingNeed);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelTrainingNeedApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelTrainingNeedApprovalRequest(var TrainingNeed: Record "Training Need")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelTrainingNeedApprovalRequestCode, TrainingNeed);
    end;
    [IntegrationEvent(false, false)]
    local procedure OnBeforesendTrainingNeedForApproval(var TrainingNeed: Record "Training Need")
    begin

    end;
    /*************************************Training Need**********************************/
    /*************************************Group Training**********************************/
    procedure RunWorkflowOnSendGroupTrainingForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendGroupTrainingForApproval'));
    end;
    procedure RunWorkflowOnCancelGroupTrainingApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelGroupTrainingApprovalRequest'));
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendGroupTrainingForApproval', '', false, false)]
    procedure RunWorkflowOnSendGroupTrainingForApproval(var GroupTraining: Record "Group Training Header")
    begin
        OnBeforesendGroupTrainingForApproval(GroupTraining);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendGroupTrainingForApprovalCode, GroupTraining);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelGroupTrainingApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelGroupTrainingApprovalRequest(var GroupTraining: Record "Group Training Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelGroupTrainingApprovalRequestCode, GroupTraining);
    end;
    [IntegrationEvent(false, false)]
    local procedure OnBeforesendGroupTrainingForApproval(var GroupTraining: Record "Group Training Header")
    begin

    end;
    /*************************************Group Training**********************************/
    /*************************************Recruitment Plan**********************************/
    procedure RunWorkflowOnSendRecruitmentPlanForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendRecruitmentPlanForApproval'));
    end;
    procedure RunWorkflowOnCancelRecruitmentPlanApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelRecruitmentPlanApprovalRequest'));
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendRecruitmentPlanForApproval', '', false, false)]
    procedure RunWorkflowOnSendRecruitmentPlanForApproval(var RecruitmentPlan: Record "Recruitment Plan")
    begin
        OnBeforesendRecruitmentPlanForApproval(RecruitmentPlan);
        WorkflowManagement.HandleEvent(RunWorkflowOnSendRecruitmentPlanForApprovalCode, RecruitmentPlan);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnCancelRecruitmentPlanApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelRecruitmentPlanApprovalRequest(var RecruitmentPlan: Record "Recruitment Plan")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelRecruitmentPlanApprovalRequestCode, RecruitmentPlan);
    end;
    [IntegrationEvent(false, false)]
    local procedure OnBeforesendRecruitmentPlanForApproval(var RecruitmentPlan: Record "Recruitment Plan")
    begin

    end;
    /*************************************Recruitment Plan**********************************/

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', false, false)]
    procedure CreateEventsLibrary()
    begin
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendHrJobsForApprovalCode, DATABASE::"HR Jobs", CreateHrJobsApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelHrJobsApprovalRequestCode, DATABASE::"HR Jobs", CancelHrJobsApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendEmployeeChangeRequestForApprovalCode, DATABASE::"Employee Change Request", CreateEmployeeChangeRequestApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelEmployeeChangeRequestApprovalRequestCode, DATABASE::"Employee Change Request", CancelEmployeeChangeRequestApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendLeaveAppForApprovalCode, DATABASE::"Leave Application", CreateLeaveAppApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelLeaveAppApprovalRequestCode, DATABASE::"Leave Application", CancelLeaveAppApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendLeavePlanForApprovalCode, DATABASE::"Leave Plan", CreateLeaveplanApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelLeavePlanApprovalRequestCode, DATABASE::"Leave Plan", CancelLeaveplanApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendLeaveRecallForApprovalCode, DATABASE::"Leave Recall", CreateLeaveRecallApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelLeaveRecallApprovalRequestCode, DATABASE::"Leave Recall", CancelLeaveRecallApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnOvertimeApplicationForApprovalCode, DATABASE::"Employee Overtime Application", CreateOvertimeApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelOvertimeApplicationApprovalRequestCode, DATABASE::"Employee Overtime Application", CancelOvertimeApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendAppraisalGoalsForApprovalCode, DATABASE::"Appraisal Header", CreateAppraisalGoalApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelAppraisalGoalsApprovalRequestCode, DATABASE::"Appraisal Header", CancelAppraisalGoalApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendJobRequisitionForApprovalCode, DATABASE::"Job Requisition", CreateJobRequisitionApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelJobRequisitionApprovalRequestCode, DATABASE::"Job Requisition", CancelJobRequisitionApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendTrainingApplicationForApprovalCode, DATABASE::"Training Application", CreateTrainingApplicationApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelTrainingApplicationApprovalRequestCode, DATABASE::"Training Application", CancelTrainingApplicationApprovalTxt, 0, false);

        
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendEmployeeExitForApprovalCode, DATABASE::"Employee Exit", CreateEmployeeExitTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelEmployeeExitApprovalRequestCode, DATABASE::"Employee Exit", CancelEmployeeExitTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendEmployeeForApprovalCode, DATABASE::Employee, CreateEmployeeTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelEmployeeApprovalRequestCode, DATABASE::Employee, CancelEmployeeTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendRequestHeaderForApprovalCode, DATABASE::"Request Header", CreateRequestHeaderApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelRequestHeaderApprovalRequestCode, DATABASE::"Request Header", CancelRequestHeaderApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendPayrollForApprovalCode, DATABASE::"Payroll Periods", createpayrollapprovaltxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelPayrollApprovalRequestCode, DATABASE::"Payroll Periods", cancelpayrollapprovaltxt, 0, false);
        
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendCommitteeForApprovalCode, DATABASE::"Committee Header", CreateCommitteeApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelCommitteeApprovalRequestCode, DATABASE::"Committee Header", CancelCommitteeApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendShortlistingCommitteeForApprovalCode, DATABASE::"Shortlisting Committee", CreateShortlistingCommitteeApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelShortlistingCommitteeApprovalRequestCode, DATABASE::"Shortlisting Committee", CancelShortlistingCommitteeApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendInterviewCommitteeForApprovalCode, DATABASE::"Interviewing Committee", CreateInterviewCommitteeApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelInterviewCommitteeApprovalRequestCode, DATABASE::"Interviewing Committee", CancelInterviewCommitteeApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendTrainingNeedForApprovalCode, DATABASE::"Training Need", CreateTrainingNeedApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelTrainingNeedApprovalRequestCode, DATABASE::"Training Need", CancelTrainingNeedApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendGroupTrainingForApprovalCode, DATABASE::"Group Training Header", CreateGroupTrainingApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelGroupTrainingApprovalRequestCode, DATABASE::"Group Training Header", CancelGroupTrainingApprovalTxt, 0, false);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendRecruitmentPlanForApprovalCode, DATABASE::"Recruitment Plan", CreateRecruitmentPlanApprovalTxt, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelRecruitmentPlanApprovalRequestCode, DATABASE::"Recruitment Plan", CancelRecruitmentPlanApprovalTxt, 0, false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventPredecessorsToLibrary', '', false, false)]
    local procedure AddEventPredecessors(EventFunctionName: Code[128])
    begin
        case EventFunctionName of
            RunWorkflowOnCancelLeaveAppApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelLeaveAppApprovalRequestCode, RunWorkflowOnSendLeaveAppForApprovalCode);
            RunWorkflowOnCancelJobRequisitionApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelJobRequisitionApprovalRequestCode, RunWorkflowOnSendJobRequisitionForApprovalCode);
            RunWorkflowOnCancelLeavePlanApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelLeavePlanApprovalRequestCode, RunWorkflowOnSendLeavePlanForApprovalCode);
            RunWorkflowOnCancelLeaveRecallApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelLeaveRecallApprovalRequestCode, RunWorkflowOnSendLeaveRecallForApprovalCode);
            RunWorkflowOnCancelOvertimeApplicationApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelOvertimeApplicationApprovalRequestCode, RunWorkflowOnOvertimeApplicationForApprovalCode);
            RunWorkflowOnCancelTrainingApplicationApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelTrainingApplicationApprovalRequestCode, RunWorkflowOnSendTrainingApplicationForApprovalCode);
            RunWorkflowOnCancelEmployeeExitApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelEmployeeExitApprovalRequestCode, RunWorkflowOnSendEmployeeExitForApprovalCode);
            RunWorkflowOnCancelEmployeeApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelEmployeeApprovalRequestCode, RunWorkflowOnSendEmployeeForApprovalCode);
            RunWorkflowOnCancelRequestHeaderApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelRequestHeaderApprovalRequestCode, RunWorkflowOnSendRequestHeaderForApprovalCode);
            RunWorkflowOnCancelPayrollApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelPayrollApprovalRequestCode, RunWorkflowOnSendPayrollForApprovalCode);
            RunWorkflowOnCancelCommitteeApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelCommitteeApprovalRequestCode, RunWorkflowOnSendCommitteeForApprovalCode);
            RunWorkflowOnCancelShortlistingCommitteeApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelShortlistingCommitteeApprovalRequestCode, RunWorkflowOnSendShortlistingCommitteeForApprovalCode);
            RunWorkflowOnCancelInterviewCommitteeApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelInterviewCommitteeApprovalRequestCode, RunWorkflowOnSendInterviewCommitteeForApprovalCode);
            RunWorkflowOnCancelTrainingNeedApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelTrainingNeedApprovalRequestCode, RunWorkflowOnSendTrainingNeedForApprovalCode);
            RunWorkflowOnCancelGroupTrainingApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelGroupTrainingApprovalRequestCode, RunWorkflowOnSendGroupTrainingForApprovalCode);
            RunWorkflowOnCancelRecruitmentPlanApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelRecruitmentPlanApprovalRequestCode, RunWorkflowOnSendRecruitmentPlanForApprovalCode);
            WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode:
                begin
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendLeaveAppForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendLeavePlanForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendLeaveRecallForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnOvertimeApplicationForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendAppraisalGoalsForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendJobRequisitionForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendHrJobsForApprovalCode());
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendTrainingApplicationForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendEmployeeExitForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendEmployeeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendRequestHeaderForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendPayrollForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendShortlistingCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendInterviewCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendTrainingNeedForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendGroupTrainingForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendRecruitmentPlanForApprovalCode);
                end;
            WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode:
                begin
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendLeaveAppForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendLeavePlanForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendLeaveRecallForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnOvertimeApplicationForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendAppraisalGoalsForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendTrainingApplicationForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendEmployeeExitForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendEmployeeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendRequestHeaderForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendPayrollForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendJobRequisitionForApprovalCode());
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendHrJobsForApprovalCode());
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendShortlistingCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendInterviewCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendTrainingNeedForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendGroupTrainingForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendRecruitmentPlanForApprovalCode);
                end;
            WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode:
                begin
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendLeaveAppForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendLeavePlanForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendLeaveRecallForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnOvertimeApplicationForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendAppraisalGoalsForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendJobRequisitionForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendHrJobsForApprovalCode());
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendTrainingApplicationForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendEmployeeExitForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendEmployeeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendRequestHeaderForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, runworkflowonsendpayrollForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendShortlistingCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendInterviewCommitteeForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendTrainingNeedForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendGroupTrainingForApprovalCode);
                    WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendRecruitmentPlanForApprovalCode);
                end;
        end;
    end;
}