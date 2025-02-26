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
            Database::"Leave Application":
                begin
                    DocumentType := RecRef.Caption;
                    FieldRef := RecRef.Field(2);
                    DocumentNo := Format(FieldRef.Value);
                    IsHandled := true;
                end;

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
        end;
    end;
    /*************Customize notification report mail*****************************/
    [EventSubscriber(ObjectType::Report, Report::"Notification Email", 'OnSetReportFieldPlaceholders', '', false, false)]
    local procedure OnSetReportFieldPlaceholders(RecRef: RecordRef; var Field1Label: Text; var Field1Value: Text; var Field2Label: Text; var Field2Value: Text; var Field3Label: Text; var Field3Value: Text)
    var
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
    begin
        case RecRef.Number of
            Database::"Leave Application":
                begin
                    RecRef.SetTable(EmpLeaveApp);
                    Field1Label := 'No. Of Days Applied';
                    Field1Value := FormatAmount(EmpLeaveApp."Days Applied");
                    Field2Label := 'Employee';
                    Field2Value := EmpLeaveApp."Employee Name" + ' (#' + Format(EmpLeaveApp."Employee No") + ')' + '   Start Date: ' + format(EmpLeaveApp."Start Date", 0, 0) + '   End Date: ' + format(EmpLeaveApp."End Date", 0, 0);
                    // Field3Label := 'Start Date: ';
                    //  Field3Value := format(EmpLeaveApp."Start Date", 0, 0)
                end;
            Database::"Bank Acc. Reconciliation":
                begin
                    RecRef.SetTable(BankRecon);
                    Field1Label := 'Amount';
                    BankRecon.CalcFields("Total Applied Amount");
                    Field1Value := format(BankRecon."Total Applied Amount");
                    Field2Label := 'Bank';
                    Field2Value := BankRecon."Bank Account No.";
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
        MailSubject := GetDocumentTypeAndNumber(NotificationEntry) + ' ' + NotificationManagement.GetActionTextFor(NotificationEntry);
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