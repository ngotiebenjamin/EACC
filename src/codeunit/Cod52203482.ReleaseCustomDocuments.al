codeunit 52203482 "Release Custom Documents"
{

    trigger OnRun()
    begin
    end;

    var
        Text001: Label 'There is nothing to release for the document of type %1 with the number %2.';
        PurchSetup: Record "Purchases & Payables Setup";
        InvtSetup: Record "Inventory Setup";
        PurchaseHeader: Record "Purchase Header";
        WhsePurchRelease: Codeunit "Whse.-Purch. Release";
        Text002: Label 'This document can only be released when the approval process is complete.';
        Text003: Label 'The approval process must be cancelled or completed to reopen this document.';
        Text005: Label 'There are unpaid prepayment invoices that are related to the document of type %1 with the number %2.';
        UnpostedPrepaymentAmountsErr: Label 'There are unposted prepayment amounts on the document of type %1 with the number %2.', Comment = '%1 - Document Type; %2 - Document No.';
        PreviewMode: Boolean;
        SkipCheckReleaseRestrictions: Boolean;

    local procedure "**************Hr Jobs********************"()
    begin
    end;


    procedure IanReopenHrJobs(var HrJobs: Record "HR Jobs")
    begin

        IanOnBeforeReopenHrjobs(HrJobs);
        if HrJobs.Status = HrJobs.Status::New then
            exit;
        HrJobs.Status := HrJobs.Status::New;
        HrJobs.Modify(true);

        IanOnAfterReopenHrJobs(HrJobs);
    end;


    procedure IanPerformManualReleaseHrJobs(var HrJobs: Record "HR Jobs")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin

        IanOnBeforeReleaseHrJobs(HrJobs);
        HrJobs.Status := HrJobs.Status::Approved;
        HrJobs.Modify(true);
        IanOnAfterReleaseHrJobs(HrJobs);
    end;


    procedure IanPerformManualReopenHrJobs(var HrJobs: Record "HR Jobs")
    begin
        if HrJobs.Status = HrJobs.Status::Approved then
            Error(Text003);

        IanReopenHrJobs(HrJobs);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseHrJobs(var HrJobs: Record "HR Jobs")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseHrJobs(var HrJobs: Record "HR Jobs")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenHrjobs(var HrJobs: Record "HR Jobs")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenHrJobs(var HrJobs: Record "HR Jobs")
    begin
    end;

    local procedure "**************Leave Application*******************"()
    begin
    end;


    procedure IanReopenLeaveApplication(var LeaveApp: Record "leave Application")
    begin
        IanOnBeforeReopenLeaveApplication(LeaveApp);
        if LeaveApp.Status = LeaveApp.Status::New then
            exit;
        LeaveApp.Status := LeaveApp.Status::New;
        LeaveApp."Leave Status" := LeaveApp."Leave Status"::Open;
        LeaveApp.Modify(true);

        IanOnAfterReopenLeaveApplication(LeaveApp);
    end;


    procedure IanPerformManualReleaseLeaveApplication(var LeaveApp: Record "leave Application")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseLeaveApplication(LeaveApp);
        LeaveApp.Status := LeaveApp.Status::Approved;
        LeaveApp.Modify(true);
        IanOnAfterReleaseLeaveApplication(LeaveApp);
    end;


    procedure IanPerformManualReopenLeaveApplication(var LeaveApp: Record "leave Application")
    begin
        if LeaveApp.Status = LeaveApp.Status::Approved then
            Error(Text003);

        IanReopenLeaveApplication(LeaveApp);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseLeaveApplication(var LeaveApp: Record "leave Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseLeaveApplication(var LeaveApp: Record "leave Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenLeaveApplication(var LeaveApp: Record "leave Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenLeaveApplication(var LeaveApp: Record "leave Application")
    begin
    end;

    local procedure "**************Leave Plan*******************"()
    begin
    end;


    procedure IanReopenLeavePlan(var LeavePlan: Record "Leave Plan")
    begin
        IanOnBeforeReopenLeavePlan(LeavePlan);
        if LeavePlan.Status = LeavePlan.Status::Open then
            exit;
        LeavePlan.Status := LeavePlan.Status::Open;
        LeavePlan.Modify(true);

        IanOnAfterReopenLeavePlan(LeavePlan);
    end;


    procedure IanPerformManualReleaseLeavePlan(var LeavePlan: Record "Leave Plan")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseLeavePlan(LeavePlan);
        LeavePlan.Status := LeavePlan.Status::Approved;
        LeavePlan.Modify(true);
        IanOnAfterReleaseLeavePlan(LeavePlan);
    end;


    procedure IanPerformManualReopenLeavePlan(var LeavePlan: Record "Leave Plan")
    begin
        if LeavePlan.Status = LeavePlan.Status::Approved then
            Error(Text003);

        IanReopenLeavePlan(LeavePlan);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseLeavePlan(var LeavePlan: Record "Leave Plan")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseLeavePlan(var LeavePlan: Record "Leave Plan")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenLeavePlan(var LeavePlan: Record "Leave Plan")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenLeavePlan(var LeavePlan: Record "Leave Plan")
    begin
    end;

    local procedure "**************Overtime Application*******************"()
    begin
    end;


    procedure IanReopenOvertimeApplication(var OvertimeApplication: Record "Employee Overtime Application")
    begin
        IanOnBeforeReopenOvertimeApplication(OvertimeApplication);
        if OvertimeApplication.Status = OvertimeApplication.Status::Open then
            exit;
        OvertimeApplication.Status := OvertimeApplication.Status::Open;
        OvertimeApplication.Modify(true);
        IanOnAfterReopenOvertimeApplication(OvertimeApplication);
    end;


    procedure IanPerformManualReleaseOvertimeApplication(var OvertimeApplication: Record "Employee Overtime Application")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        Codefactory: Codeunit IanSoftFactory;
    begin
        IanOnBeforeReleaseOvertimeApplication(OvertimeApplication);
        OvertimeApplication.Status := OvertimeApplication.Status::Approved;
        OvertimeApplication.Modify(true);
        Codefactory.NotifyOvertimeApproval(OvertimeApplication);
        IanOnAfterReleaseOvertimeApplication(OvertimeApplication);
    end;


    procedure IanPerformManualReopenOvertimeApplication(var OvertimeApplication: Record "Employee Overtime Application")
    begin
        if OvertimeApplication.Status = OvertimeApplication.Status::Approved then
            Error(Text003);

        IanReopenOvertimeApplication(OvertimeApplication);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseOvertimeApplication(var OvertimeApplication: Record "Employee Overtime Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseOvertimeApplication(var OvertimeApplication: Record "Employee Overtime Application")

    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenOvertimeApplication(var OvertimeApplication: Record "Employee Overtime Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenOvertimeApplication(var OvertimeApplication: Record "Employee Overtime Application")
    begin
    end;

    local procedure "**************Appraisal Goals*******************"()
    begin
    end;


    procedure IanReopenAppraisalGoals(var AppraisalHeader: Record "Appraisal Header")
    begin
        IanOnBeforeReopenAppraisalGoals(AppraisalHeader);
        if AppraisalHeader."Goal Setting Status" = AppraisalHeader."Goal Setting Status"::"Supervisor Two" then
            exit;
        AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::New;
        AppraisalHeader.Modify(true);
        IanOnAfterReopenAppraisalGoals(AppraisalHeader);
    end;


    procedure IanPerformManualReleaseAppraisalGoals(var AppraisalHeader: Record "Appraisal Header")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseAppraisalGoals(AppraisalHeader);
        AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::"Supervisor Two";
        AppraisalHeader.Modify(true);
        IanOnAfterReleaseAppraisalGoals(AppraisalHeader);
    end;


    procedure IanPerformManualReopenAppraisalGoals(var AppraisalHeader: Record "Appraisal Header")
    begin
        if AppraisalHeader."Goal Setting Status" = AppraisalHeader."Goal Setting Status"::"Supervisor Two" then
            Error(Text003);

        IanReopenAppraisalGoals(AppraisalHeader);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseAppraisalGoals(var AppraisalHeader: Record "Appraisal Header")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseAppraisalGoals(var AppraisalHeader: Record "Appraisal Header")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenAppraisalGoals(var AppraisalHeader: Record "Appraisal Header")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenAppraisalGoals(var AppraisalHeader: Record "Appraisal Header")
    begin
    end;

    local procedure "**************Job Requisition*******************"()
    begin
    end;


    procedure IanReopenJobRequsition(var JobRequisition: Record "Job Requisition")
    begin
        IanOnBeforeReopenJobRequsition(JobRequisition);
        if JobRequisition.Status = JobRequisition.Status::New then
            exit;
        JobRequisition.Status := JobRequisition.Status::New;
        JobRequisition.Modify(true);
        IanOnAfterReopenJobRequsition(JobRequisition);
    end;


    procedure IanPerformManualReleaseJobRequsition(var JobRequisition: Record "Job Requisition")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseJobRequsition(JobRequisition);
        JobRequisition.Status := JobRequisition.Status::Approved;
        JobRequisition."Date Approved" := Today;
        JobRequisition.Modify(true);
        IanOnAfterReleaseJobRequsition(JobRequisition);
    end;


    procedure IanPerformManualReopenJobRequsition(var JobRequisition: Record "Job Requisition")
    begin
        if JobRequisition.Status = JobRequisition.Status::Approved then
            Error(Text003);

        IanReopenJobRequsition(JobRequisition);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseJobRequsition(var JobRequisition: Record "Job Requisition")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseJobRequsition(var JobRequisition: Record "Job Requisition")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenJobRequsition(var JobRequisition: Record "Job Requisition")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenJobRequsition(var JobRequisition: Record "Job Requisition")
    begin
    end;

    local procedure "**************Training Application*******************"()
    begin
    end;


    procedure IanReopenTrainingApplication(var TrainingApp: Record "Training Application")
    begin
        IanOnBeforeReopenTrainingApplication(TrainingApp);
        if TrainingApp.Status = TrainingApp.Status::New then
            exit;
        TrainingApp.Status := TrainingApp.Status::New;
        TrainingApp.Modify(true);
        IanOnAfterReopenTrainingApplication(TrainingApp);
    end;


    procedure IanPerformManualReleaseTrainingApplication(var TrainingApp: Record "Training Application")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseTrainingApplication(TrainingApp);
        TrainingApp.Status := TrainingApp.Status::Approved;
        TrainingApp.Modify(true);
        IanOnAfterReleasTrainingApplication(TrainingApp);
    end;


    procedure IanPerformManualReopenTrainingApplication(var TrainingApp: Record "Training Application")
    begin
        if TrainingApp.Status = TrainingApp.Status::Approved then
            Error(Text003);

        IanReopenTrainingApplication(TrainingApp);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseTrainingApplication(var TrainingApp: Record "Training Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleasTrainingApplication(var TrainingApp: Record "Training Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenTrainingApplication(var TrainingApp: Record "Training Application")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenTrainingApplication(var TrainingApp: Record "Training Application")
    begin
    end;

    local procedure "**************Request Header*******************"()
    begin
    end;


    procedure IanReopenRequestHeader(var RequestHeader: Record "Request Header")
    begin
        IanOnBeforeReopenRequestHeader(RequestHeader);
        if RequestHeader.Status = RequestHeader.Status::New then
            exit;
        RequestHeader.Status := RequestHeader.Status::New;
        RequestHeader.Modify(true);
        IanOnAfterReopenRequestHeader(RequestHeader);
    end;


    procedure IanPerformManualReleaseRequestHeader(var RequestHeader: Record "Request Header")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        IanOnBeforeReleaseRequestHeader(RequestHeader);
        RequestHeader.Status := RequestHeader.Status::Approved;
        if RequestHeader."Request Type" in [RequestHeader."Request Type"::Imprest] then begin
            SalesReceivablesSetup.Get;
        end;
        RequestHeader."Date Approved" := Today;
        RequestHeader.Modify(true);
        if RequestHeader."Request Type" = RequestHeader."Request Type"::"Salary Advance" then
            IanOnAfterReleasRequestHeader(RequestHeader);
    end;


    procedure IanPerformManualReopenRequestHeader(var RequestHeader: Record "Request Header")
    begin
        if RequestHeader.Status = RequestHeader.Status::Approved then
            Error(Text003);

        IanReopenRequestHeader(RequestHeader);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseRequestHeader(var RequestHeader: Record "Request Header")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleasRequestHeader(var RequestHeader: Record "Request Header")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenRequestHeader(var RequestHeader: Record "Request Header")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenRequestHeader(var RequestHeader: Record "Request Header")
    begin
    end;

    local procedure "**************Employee Exit*******************"()
    begin
    end;


    procedure IanReopenEmployeeExit(var EmployeeExit: Record "Employee Exit")
    begin
        IanOnBeforeReopenEmployeeExit(EmployeeExit);
        if EmployeeExit.Status = EmployeeExit.Status::New then
            exit;
        EmployeeExit.Status := EmployeeExit.Status::New;
        EmployeeExit.Modify(true);
        IanOnAfterReopenEmployeeExit(EmployeeExit);
    end;


    procedure IanPerformManualReleaseEmployeeExit(var EmployeeExit: Record "Employee Exit")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseEmployeeExit(EmployeeExit);
        EmployeeExit.Status := EmployeeExit.Status::Approved;
        EmployeeExit.Modify(true);
        IanOnAfterReleaseEmployeeExit(EmployeeExit);
    end;


    procedure IanPerformManualReopenEmployeeExit(var EmployeeExit: Record "Employee Exit")
    begin
        if EmployeeExit.Status = EmployeeExit.Status::Approved then
            Error(Text003);

        IanReopenEmployeeExit(EmployeeExit);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseEmployeeExit(var EmployeeExit: Record "Employee Exit")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterReleaseEmployeeExit(var EmployeeExit: Record "Employee Exit")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenEmployeeExit(var EmployeeExit: Record "Employee Exit")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenEmployeeExit(var EmployeeExit: Record "Employee Exit")
    begin
    end;

    local procedure "**************Employee*******************"()
    begin
    end;


    procedure IanReopenEmployee(var Employee: Record Employee)
    begin
        IanOnBeforeReopenEmployee(Employee);
        if Employee."employee status" = Employee."employee status"::New then
            exit;
        Employee."employee status" := Employee."employee status"::New;
        Employee.Modify(true);
        IanOnAfterReopenEmployee(Employee);
    end;


    procedure IanPerformManualReleaseEmployee(var Employee: Record Employee)
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseEmployee(Employee);
        Employee."Employee Status" := Employee."Employee Status"::Active;
        Employee.Modify();
        IanOnAfterReleaseEmployee(Employee);
    end;


    procedure IanPerformManualReopenEmployee(var Employee: Record Employee)
    begin
        if Employee."Employee Status" = Employee."Employee Status"::Active then
            Error(Text003);

        IanReopenEmployee(Employee);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseEmployee(var Employee: Record Employee)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterReleaseEmployee(var Employee: Record Employee)
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenEmployee(var Employee: Record Employee)
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenEmployee(var Employee: Record Employee)
    begin
    end;

    local procedure "*************Payroll*******************"()
    begin
    end;


    procedure IanReopenPayroll(var PayrollPeriods: Record "Payroll Periods")
    begin
        IanOnBeforeReopenPayroll(PayrollPeriods);
        if PayrollPeriods.Status = PayrollPeriods.Status::New then
            exit;
        PayrollPeriods.Status := PayrollPeriods.Status::New;
        PayrollPeriods.Modify(true);

        IanOnAfterReopenPayroll(PayrollPeriods);
    end;


    procedure IanPerformManualReleasePayroll(var PayrollPeriods: Record "Payroll Periods")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleasePayroll(PayrollPeriods);
        PayrollPeriods.Status := PayrollPeriods.Status::Approved;
        PayrollPeriods.Modify(true);
        IanOnAfterReleasePayroll(PayrollPeriods);
    end;


    procedure IanPerformManualReopenPayroll(var PayrollPeriods: Record "Payroll Periods")
    begin
        if PayrollPeriods.Status = PayrollPeriods.Status::Approved then
            Error(Text003);

        IanReopenPayroll(PayrollPeriods);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleasePayroll(var PayrollPeriods: Record "Payroll Periods")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleasePayroll(var PayrollPeriods: Record "Payroll Periods")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenPayroll(var PayrollPeriods: Record "Payroll Periods")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenPayroll(var PayrollPeriods: Record "Payroll Periods")
    begin
    end;

    local procedure "*************Contract Extension*******************"()
    begin
    end;



    local procedure "*************Employee Document Upload*******************"()
    begin
    end;


    procedure IanReopenEmployeeDocumentUpload(var AttachementUploadRequest: Record "Attachement Upload Request")
    begin
        IanOnBeforeReopenEmployeeDocumentUpload(AttachementUploadRequest);
        if AttachementUploadRequest.Status = AttachementUploadRequest.Status::New then
            exit;
        AttachementUploadRequest.Status := AttachementUploadRequest.Status::New;
        AttachementUploadRequest.Modify(true);
        IanOnAfterReopenEmployeeDocumentUpload(AttachementUploadRequest);
    end;


    procedure IanPerformManualReleaseEmployeeDocumentUpload(var AttachementUploadRequest: Record "Attachement Upload Request")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseEmployeeDocumentUpload(AttachementUploadRequest);
        AttachementUploadRequest.Status := AttachementUploadRequest.Status::Approved;
        AttachementUploadRequest.Modify(true);
        IanOnAfterReleaseEmployeeDocumentUpload(AttachementUploadRequest);
    end;


    procedure IanPerformManualReopenEmployeeDocumentUpload(var AttachementUploadRequest: Record "Attachement Upload Request")
    begin
        if AttachementUploadRequest.Status = AttachementUploadRequest.Status::Approved then
            Error(Text003);

        IanReopenEmployeeDocumentUpload(AttachementUploadRequest);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseEmployeeDocumentUpload(var AttachementUploadRequest: Record "Attachement Upload Request")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseEmployeeDocumentUpload(var AttachementUploadRequest: Record "Attachement Upload Request")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenEmployeeDocumentUpload(var AttachementUploadRequest: Record "Attachement Upload Request")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenEmployeeDocumentUpload(var AttachementUploadRequest: Record "Attachement Upload Request")
    begin
    end;


    local procedure "**************Medical Claim*******************"()
    begin
    end;


    procedure IanReopenMedicalClaim(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    begin
        IanOnBeforeReopenMedicalClaim(MedicalCoverReceipt);
        if MedicalCoverReceipt.Status = MedicalCoverReceipt.Status::New then
            exit;
        MedicalCoverReceipt.Status := MedicalCoverReceipt.Status::New;
        MedicalCoverReceipt.Modify(true);

        IanOnAfterReopenMedicalClaim(MedicalCoverReceipt);
    end;


    procedure IanPerformManualReleaseMedicalClaim(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseMedicalClaim(MedicalCoverReceipt);
        MedicalCoverReceipt.Status := MedicalCoverReceipt.Status::Approved;
        MedicalCoverReceipt.Modify(true);
        IanOnAfterReleaseMedicalClaim(MedicalCoverReceipt);
    end;


    procedure IanPerformManualReopenMedicalClaim(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    begin
        if MedicalCoverReceipt.Status = MedicalCoverReceipt.Status::Approved then
            Error(Text003);

        IanReopenMedicalClaim(MedicalCoverReceipt);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseMedicalClaim(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseMedicalClaim(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenMedicalClaim(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenMedicalClaim(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    begin
    end;

    local procedure "**************Leave Recall*******************"()
    begin
    end;


    procedure IanReopenLeaveRecall(var LeaveRecall: Record "leave Recall")
    begin
        IanOnBeforeReopenLeaveRecall(LeaveRecall);
        if LeaveRecall.Status = LeaveRecall.Status::New then
            exit;
        LeaveRecall.Status := LeaveRecall.Status::New;
        LeaveRecall.Modify(true);
        IanOnAfterReopenLeaveRecall(LeaveRecall);
    end;


    procedure IanPerformManualReleaseLeaveRecall(var LeaveRecall: Record "leave Recall")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseLeaveRecall(LeaveRecall);
        LeaveRecall.Status := LeaveRecall.Status::Approved;
        LeaveRecall.Modify(true);
        IanOnAfterReleaseLeaveRecall(LeaveRecall);
    end;


    procedure IanPerformManualReopenLeaveRecall(var LeaveRecall: Record "leave Recall")
    begin
        if LeaveRecall.Status = LeaveRecall.Status::Approved then
            Error(Text003);

        IanReopenLeaveRecall(LeaveRecall);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseLeaveRecall(var LeaveRecall: Record "leave Recall")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseLeaveRecall(var LeaveRecall: Record "leave Recall")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenLeaveRecall(var LeaveRecall: Record "leave Recall")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReopenLeaveRecall(var LeaveRecall: Record "leave Recall")
    begin
    end;


    local procedure "**************Change Request*******************"()
    begin
    end;


    procedure IanReopenChangeRequest(var EmpChangeReq: Record "Employee Change Request")
    begin
        IanOnBeforeReleaseChangeRequest(EmpChangeReq);
        if EmpChangeReq."Approval Status" = EmpChangeReq."Approval Status"::Approved then
            exit;
        EmpChangeReq."Approval Status" := EmpChangeReq."Approval Status"::New;
        EmpChangeReq.Modify(true);
        IanOnAfterReopenChangeRequest(EmpChangeReq);
    end;


    procedure IanPerformManualReleaseEmployeeChangeRequest(var EmpChangeReq: Record "Employee Change Request")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseChangeRequest(EmpChangeReq);
        EmpChangeReq."Approval Status" := EmpChangeReq."Approval Status"::Approved;
        EmpChangeReq.Modify(true);
        IanOnAfterReleaseChangeRequest(EmpChangeReq);
    end;


    procedure IanPerformManualReopenChangeRequest(var EmpChangeReq: Record "Employee Change Request")
    begin
        if EmpChangeReq."Approval Status" = EmpChangeReq."Approval Status"::Approved then
            Error(Text003);

        IanReopenChangeRequest(EmpChangeReq);
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReleaseChangeRequest(var EmpChangeReq: Record "Employee Change Request")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnAfterReleaseChangeRequest(var EmpChangeReq: Record "Employee Change Request")
    begin
    end;

    [IntegrationEvent(false, false)]

    local procedure IanOnBeforeReopenChangeRequest(var EmpChangeReq: Record "Employee Change Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenChangeRequest(var EmpChangeReq: Record "Employee Change Request")
    begin
    end;
    /**********************************Committee **********************************/
    local procedure IanReopenCommittee(var CommitteeHeader: Record "Committee Header")
    begin
        IanOnBeforeReopenCommittee(CommitteeHeader);
        if CommitteeHeader."Approval Status" = CommitteeHeader."Approval Status"::Open then
            exit;
        CommitteeHeader."Approval Status" := CommitteeHeader."Approval Status"::Open;
        CommitteeHeader.Modify(true);
        IanOnAfterReopenCommittee(CommitteeHeader);
    end;
    procedure IanPerformManualReleaseCommittee(var CommitteeHeader: Record "Committee Header")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseCommittee(CommitteeHeader);
        CommitteeHeader."Approval Status" := CommitteeHeader."Approval Status"::Approved;
        CommitteeHeader.Modify(true);
        IanOnAfterReleaseCommittee(CommitteeHeader);
    end;
    procedure IanPerformManualReopenCommittee(var CommitteeHeader: Record "Committee Header")
    begin
        if CommitteeHeader."Approval Status" = CommitteeHeader."Approval Status"::Approved then
            Error(Text003);
        IanReopenCommittee(CommitteeHeader);
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReleaseCommittee(var CommitteeHeader: Record "Committee Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReleaseCommittee(var CommitteeHeader: Record "Committee Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReopenCommittee(var CommitteeHeader: Record "Committee Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenCommittee(var CommitteeHeader: Record "Committee Header")
    begin
    end;
    /**********************************End Committee **********************************/
    /**********************************Shortlisting Committee **********************************/
    local procedure IanReopenShortlistingCommittee(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
        IanOnBeforeReopenShortlistingCommittee(ShortlistingCommittee);
        if ShortlistingCommittee."Approval Status" = ShortlistingCommittee."Approval Status"::New then
            exit;
        ShortlistingCommittee."Approval Status" := ShortlistingCommittee."Approval Status"::New;
        ShortlistingCommittee.Modify(true);
        IanOnAfterReopenShortlistingCommittee(ShortlistingCommittee);
    end;
    procedure IanPerformManualReleaseShortlistingCommittee(var ShortlistingCommittee: Record "Shortlisting Committee")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseShortlistingCommittee(ShortlistingCommittee);
        ShortlistingCommittee."Approval Status" := ShortlistingCommittee."Approval Status"::Approved;
        ShortlistingCommittee.Modify(true);
        IanOnAfterReleaseShortlistingCommittee(ShortlistingCommittee);
    end;
    procedure IanPerformManualReopenShortlistingCommittee(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
        if ShortlistingCommittee."Approval Status" = ShortlistingCommittee."Approval Status"::Approved then
            Error(Text003);
        IanReopenShortlistingCommittee(ShortlistingCommittee);
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReleaseShortlistingCommittee(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReleaseShortlistingCommittee(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReopenShortlistingCommittee(var ShortlistingCommittee: Record "Shortlisting Committee")  
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenShortlistingCommittee(var ShortlistingCommittee: Record "Shortlisting Committee")
    begin
    end;
    /**********************************End Shortlisting Committee **********************************/
    /************************************Interviewing Committee **********************************/
    local procedure IanReopenInterviewingCommittee(var InterviewingCommittee: Record "Interviewing Committee")
    begin
        IanOnBeforeReopenInterviewingCommittee(InterviewingCommittee);
        if InterviewingCommittee."Approval Status" = InterviewingCommittee."Approval Status"::New then
            exit;
        InterviewingCommittee."Approval Status" := InterviewingCommittee."Approval Status"::New;
        InterviewingCommittee.Modify(true);
        IanOnAfterReopenInterviewingCommittee(InterviewingCommittee);
    end;
    procedure IanPerformManualReleaseInterviewingCommittee(var InterviewingCommittee: Record "Interviewing Committee")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseInterviewingCommittee(InterviewingCommittee);
        InterviewingCommittee."Approval Status" := InterviewingCommittee."Approval Status"::Approved;
        InterviewingCommittee.Modify(true);
        IanOnAfterReleaseInterviewingCommittee(InterviewingCommittee);
    end;
    procedure IanPerformManualReopenInterviewingCommittee(var InterviewingCommittee: Record "Interviewing Committee")
    begin
        if InterviewingCommittee."Approval Status" = InterviewingCommittee."Approval Status"::Approved then
            Error(Text003);
        IanReopenInterviewingCommittee(InterviewingCommittee);
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReleaseInterviewingCommittee(var InterviewingCommittee: Record "Interviewing Committee")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReleaseInterviewingCommittee(var InterviewingCommittee: Record "Interviewing Committee")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReopenInterviewingCommittee(var InterviewingCommittee: Record "Interviewing Committee")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenInterviewingCommittee(var InterviewingCommittee: Record "Interviewing Committee")
    begin
    end;
    /**********************************End Interviewing Committee **********************************/
    /**********************************Training Need **********************************/
    local procedure IanReopenTrainingNeed(var TrainingNeed: Record "Training Need")
    begin
        IanOnBeforeReopenTrainingNeed(TrainingNeed);
        if TrainingNeed."Approval Status" = TrainingNeed."Approval Status"::New then
            exit;
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::New;
        TrainingNeed.Modify(true);
        IanOnAfterReopenTrainingNeed(TrainingNeed);
    end;
    procedure IanPerformManualReleaseTrainingNeed(var TrainingNeed: Record "Training Need")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseTrainingNeed(TrainingNeed);
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::Approved;
        TrainingNeed.Modify(true);
        IanOnAfterReleaseTrainingNeed(TrainingNeed);
    end;
    procedure IanPerformManualReopenTrainingNeed(var TrainingNeed: Record "Training Need")
    begin
        if TrainingNeed."Approval Status" = TrainingNeed."Approval Status"::Approved then
            Error(Text003);
        IanReopenTrainingNeed(TrainingNeed);
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReleaseTrainingNeed(var TrainingNeed: Record "Training Need")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReleaseTrainingNeed(var TrainingNeed: Record "Training Need")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReopenTrainingNeed(var TrainingNeed: Record "Training Need")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenTrainingNeed(var TrainingNeed: Record "Training Need")
    begin
    end;
    /**********************************End Training Need **********************************/
    /**********************************Group Training **********************************/
    local procedure IanReopenGroupTraining(var GroupTraining: Record "Group Training Header")
    begin
        IanOnBeforeReopenGroupTraining(GroupTraining);
        if GroupTraining."Approval Status" = GroupTraining."Approval Status"::New then
            exit;
        GroupTraining."Approval Status" := GroupTraining."Approval Status"::New;
        GroupTraining.Modify(true);
        IanOnAfterReopenGroupTraining(GroupTraining);
    end;
    procedure IanPerformManualReleaseGroupTraining(var GroupTraining: Record "Group Training Header")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseGroupTraining(GroupTraining);
        GroupTraining."Approval Status" := GroupTraining."Approval Status"::Approved;
        GroupTraining.Modify(true);
        IanOnAfterReleaseGroupTraining(GroupTraining);
    end;
    procedure IanPerformManualReopenGroupTraining(var GroupTraining: Record "Group Training Header")
    begin
        if GroupTraining."Approval Status" = GroupTraining."Approval Status"::Approved then
            Error(Text003);
        IanReopenGroupTraining(GroupTraining);
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReleaseGroupTraining(var GroupTraining: Record "Group Training Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReleaseGroupTraining(var GroupTraining: Record "Group Training Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReopenGroupTraining(var GroupTraining: Record "Group Training Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenGroupTraining(var GroupTraining: Record "Group Training Header")
    begin
    end;
    /**********************************End Group Training **********************************/
    /**********************************Recruitment Plan **********************************/
    local procedure IanReopenRecruitmentPlan(var RecruitmentPlan: Record "Recruitment Plan")
    begin
        IanOnBeforeReopenRecruitmentPlan(RecruitmentPlan);
        if RecruitmentPlan."Approval Status" = RecruitmentPlan."Approval Status"::Open then
            exit;
        RecruitmentPlan."Approval Status" := RecruitmentPlan."Approval Status"::Open;
        RecruitmentPlan.Modify(true);
        IanOnAfterReopenRecruitmentPlan(RecruitmentPlan);
    end;
    procedure IanPerformManualReleaseRecruitmentPlan(var RecruitmentPlan: Record "Recruitment Plan")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        IanOnBeforeReleaseRecruitmentPlan(RecruitmentPlan);
        RecruitmentPlan."Approval Status" := RecruitmentPlan."Approval Status"::Approved;
        RecruitmentPlan.Modify(true);
        IanOnAfterReleaseRecruitmentPlan(RecruitmentPlan);
    end;
    procedure IanPerformManualReopenRecruitmentPlan(var RecruitmentPlan: Record "Recruitment Plan")
    begin
        if RecruitmentPlan."Approval Status" = RecruitmentPlan."Approval Status"::Approved then
            Error(Text003);
        IanReopenRecruitmentPlan(RecruitmentPlan);
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReleaseRecruitmentPlan(var RecruitmentPlan: Record "Recruitment Plan")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReleaseRecruitmentPlan(var RecruitmentPlan: Record "Recruitment Plan")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReopenRecruitmentPlan(var RecruitmentPlan: Record "Recruitment Plan")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenRecruitmentPlan(var RecruitmentPlan: Record "Recruitment Plan")
    begin
    end;
    /**********************************End Recruitment Plan **********************************/

    // [EventSubscriber(ObjectType::Codeunit, 1535, 'IanOnAfterRejectDocument', '', false, false)]
    // local procedure IanRejectContractRenewal(var ApprovalEntry: Record "Approval Entry")
    // var
    //     EmployeeChangeRequest: Record "Employee Change Request";
    // begin
    //     if ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::"Contract Renewal"] then
    //       begin
    //         if EmployeeChangeRequest.Get(ApprovalEntry."Document No.") then
    //           begin
    //             EmployeeChangeRequest."Approval Status":=EmployeeChangeRequest."Approval Status"::New;
    //             EmployeeChangeRequest.Modify(true);
    //             IanOnAfterRejectRenewal(EmployeeChangeRequest);
    //           end;
    //       end;
    // end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterRejectRenewal(var EmployeeChangeRequest: Record "Employee Change Request")
    begin
    end;




    
}

