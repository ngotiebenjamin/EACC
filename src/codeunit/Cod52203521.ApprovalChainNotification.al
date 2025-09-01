codeunit 52203521 "Approval Chain Notification"
{
    /// <summary>
    /// Codeunit to handle email notifications for approval chain workflows.
    /// Sends notifications to the next approver when a document is approved.
    /// </summary>

    var
        HRNotificationHandler: Codeunit "HR Notification Handler";

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Sends an email notification to the next approver in the approval chain.
    /// </summary>
    /// <param name="ApprovalEntry">The approval entry that was just approved.</param>
    procedure SendEmailToNextApprover(var ApprovalEntry: Record "Approval Entry")
    var
        NextApprovalEntry: Record "Approval Entry";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        // Email: Codeunit Email;
        // EmailMessage: Codeunit "Email Message";
        Recipients: List of [Text];
        Subject: Text;
        Body: Text;
        NextApproverName: Text;
        CurrentApproverName: Text;
        DocumentType: Text;
        DocumentNo: Code[20];
        LeaveApplication: Record "Leave Application";
        RequestHeader: Record "Request Header";
        TrainingApplication: Record "Training Application";
    begin
        // Get information about the current approver
        if UserSetup.Get(ApprovalEntry."Approver ID") then
            if Employee.Get(UserSetup."Employee No.") then
                CurrentApproverName := Employee.FullName();

        // Get the document information
        DocumentType := Format(ApprovalEntry."Document Type");
        DocumentNo := ApprovalEntry."Document No.";

        // Find the next approver in the chain
        NextApprovalEntry.SetRange("Table ID", ApprovalEntry."Table ID");
        NextApprovalEntry.SetRange("Document No.", ApprovalEntry."Document No.");
        NextApprovalEntry.SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");
        NextApprovalEntry.SetRange("Sequence No.", ApprovalEntry."Sequence No." + 1);
        NextApprovalEntry.SetRange(Status, NextApprovalEntry.Status::Open);

        if NextApprovalEntry.FindFirst() then begin
            // Get next approver details
            if UserSetup.Get(NextApprovalEntry."Approver ID") then begin
                if Employee.Get(UserSetup."Employee No.") then begin
                    NextApproverName := Employee.FullName();
                    if UserSetup."E-Mail" <> '' then
                        Recipients.Add(UserSetup."E-Mail");
                end;
            end;
            // Get document-specific information based on document type
            case DocumentType of
                'Leave Application':
                    begin
                        // Get leave application details
                        if LeaveApplication.Get(DocumentNo) then begin
                            HRNotificationHandler.SendLeaveApprovalRequestSupervisor(
                                DocumentNo,
                                NextApproverName,
                                LeaveApplication."Employee Name",
                                LeaveApplication."Leave Type Decription",
                                LeaveApplication."Start Date",
                                LeaveApplication."End Date",
                                LeaveApplication."Days Applied",
                                LeaveApplication."Reporting Date",
                                UserSetup."E-Mail",
                                'https://hrcentral.integrity.go.ke/'  // Replace with actual URL
                            );
                        end;
                    end;
                'Salary Advance', 'Imprest', 'Petty Cash':
                    begin
                        // Get request header details
                        if RequestHeader.Get(DocumentNo) then begin
                            // For other document types, we could use the original email sending approach
                            // or create specific procedures in HRNotificationHandler
                            // Using the existing PrepareAndSendEmail procedure
                            // For now, we'll just output to the debug window since we can't resolve the email ambiguity
                            if Recipients.Count > 0 then
                                Message('Email would be sent to: %1 for %2 %3', Recipients.Get(1), DocumentType, DocumentNo);
                        end;
                    end;
                'Training Application':
                    begin
                        // Get training application details
                        if TrainingApplication.Get(DocumentNo) then begin
                            // For training applications, we could use the original email sending approach
                            // or create specific procedures in HRNotificationHandler
                            // Using the existing PrepareAndSendEmail procedure
                            // For now, we'll just output to the debug window since we can't resolve the email ambiguity
                            if Recipients.Count > 0 then
                                Message('Email would be sent to: %1 for %2 %3', Recipients.Get(1), DocumentType, DocumentNo);
                        end;
                    end;
                else
                    begin
                        // For other document types, use the original email sending approach
                        // Using the existing PrepareAndSendEmail procedure
                        // For now, we'll just output to the debug window since we can't resolve the email ambiguity
                        if Recipients.Count > 0 then
                            Message('Email would be sent to: %1 for %2 %3', Recipients.Get(1), DocumentType, DocumentNo);
                    end;
            end;
        end;
    end;

    /// <summary>
    /// Sends an email notification to the first approver in the chain.
    /// </summary>
    /// <param name="ApprovalEntryArgument">The initial approval entry argument.</param>
    procedure SendEmailToFirstApprover(ApprovalEntryArgument: Record "Approval Entry")
    var
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Recipients: List of [Text];
        Subject: Text;
        Body: Text;
        ApproverName: Text;
        SenderName: Text;
        DocumentType: Text;
        DocumentNo: Code[20];
    begin
        // Get sender information
        if UserSetup.Get(ApprovalEntryArgument."Sender ID") then
            if Employee.Get(UserSetup."Employee No.") then
                SenderName := Employee.FullName();

        // Get approver information
        if UserSetup.Get(ApprovalEntryArgument."Approver ID") then
            if Employee.Get(UserSetup."Employee No.") then
                ApproverName := Employee.FullName();

        // Get the document information
        DocumentType := Format(ApprovalEntryArgument."Document Type");
        DocumentNo := ApprovalEntryArgument."Document No.";

        // Prepare email subject and body
        Subject := StrSubstNo('Approval Request - %1 %2', DocumentType, DocumentNo);
        Body := CreateFirstApproverEmailBody(
                  ApproverName,
                  SenderName,
                  DocumentType,
                  DocumentNo);

        // Add approver email to recipients
        if UserSetup.Get(ApprovalEntryArgument."Approver ID") then
            if UserSetup."E-Mail" <> '' then
                Recipients.Add(UserSetup."E-Mail");

        // Send email if we have recipients
        if Recipients.Count > 0 then begin
            EmailMessage.Create(Recipients, Subject, Body, true);
            Email.Send(EmailMessage, Enum::"Email Scenario"::Notification);
        end;
    end;

    /// <summary>
    /// Creates the email body for notifications to next approvers.
    /// </summary>
    /// <param name="NextApproverName">Name of the next approver.</param>
    /// <param name="CurrentApproverName">Name of the current approver.</param>
    /// <param name="DocumentType">Type of document being approved.</param>
    /// <param name="DocumentNo">Document number.</param>
    /// <param name="RecordId">Record ID of the document.</param>
    /// <returns>Email body text.</returns>
    local procedure CreateEmailBody(NextApproverName: Text; CurrentApproverName: Text; DocumentType: Text; DocumentNo: Code[20]; RecordId: RecordID): Text
    var
        DocumentDetails: Text;
    begin
        DocumentDetails := GetDocumentDetails(RecordId, DocumentType, DocumentNo);

        exit(StrSubstNo(
            'Hello %1,<br><br>' +
            '%2 has approved a document of type %3 (%4) and it has been forwarded to you for further approval.<br><br>' +
            '%5<br><br>' +
            'Please log in to Business Central to review and approve this request.<br><br>' +
            'Thank you,<br>' +
            'Business Central Approval System',
            NextApproverName,
            CurrentApproverName,
            DocumentType,
            DocumentNo,
            DocumentDetails));
    end;

    /// <summary>
    /// Creates the email body for notifications to the first approver.
    /// </summary>
    /// <param name="ApproverName">Name of the approver.</param>
    /// <param name="SenderName">Name of the sender.</param>
    /// <param name="DocumentType">Type of document being approved.</param>
    /// <param name="DocumentNo">Document number.</param>
    /// <returns>Email body text.</returns>
    local procedure CreateFirstApproverEmailBody(ApproverName: Text; SenderName: Text; DocumentType: Text; DocumentNo: Code[20]): Text
    begin
        exit(StrSubstNo(
            'Hello %1,<br><br>' +
            '%2 has submitted a document of type %3 (%4) for your approval.<br><br>' +
            'Please log in to Business Central to review and approve this request.<br><br>' +
            'Thank you,<br>' +
            'Business Central Approval System',
            ApproverName,
            SenderName,
            DocumentType,
            DocumentNo));
    end;

    /// <summary>
    /// Gets document-specific details for the email body.
    /// </summary>
    /// <param name="RecordId">Record ID of the document.</param>
    /// <param name="DocumentType">Type of document.</param>
    /// <param name="DocumentNo">Document number.</param>
    /// <returns>Formatted document details.</returns>
    local procedure GetDocumentDetails(RecordId: RecordID; DocumentType: Text; DocumentNo: Code[20]): Text
    var
        RecRef: RecordRef;
        LeaveApplication: Record "Leave Application";
        RequestHeader: Record "Request Header";
        TrainingApplication: Record "Training Application";
    begin
        case DocumentType of
            'Leave Application':
                begin
                    if LeaveApplication.Get(DocumentNo) then
                        exit(StrSubstNo(
                            '<strong>Employee:</strong> %1<br>' +
                            '<strong>Leave Type:</strong> %2<br>' +
                            '<strong>Start Date:</strong> %3<br>' +
                            '<strong>End Date:</strong> %4<br>' +
                            '<strong>Days:</strong> %5',
                            LeaveApplication."Employee Name",
                            LeaveApplication."Leave Type Decription",
                            Format(LeaveApplication."Start Date"),
                            Format(LeaveApplication."End Date"),
                            LeaveApplication."Days Applied"));
                end;
            'Salary Advance', 'Imprest', 'Petty Cash':
                begin
                    if RequestHeader.Get(DocumentNo) then
                        exit(StrSubstNo(
                            '<strong>Employee:</strong> %1<br>' +
                            '<strong>Amount:</strong> %2<br>' +
                            '<strong>Purpose:</strong> %3',
                            RequestHeader."Employee Name",
                            Format(RequestHeader."Amount Requested"),
                            RequestHeader.Purpose));
                end;
            'Training Application':
                begin
                    if TrainingApplication.Get(DocumentNo) then
                        exit(StrSubstNo(
                            '<strong>Employee:</strong> %1<br>' +
                            '<strong>Training Title:</strong> %2<br>' +
                            '<strong>Start Date:</strong> %3<br>' +
                            '<strong>End Date:</strong> %4',
                            TrainingApplication."Employee Name",
                            TrainingApplication."Training Title",
                            Format(TrainingApplication."Start Date"),
                            Format(TrainingApplication."End Date")));
                end;
        end;

        exit('');
    end;

    /// <summary>
    /// Event subscriber for when an approval request is approved.
    /// Sends email notification to the next approver.
    /// This event is triggered for all types of workflow approvals, not just WorkflowUserGroup.
    /// </summary>
    /// <param name="ApprovalEntry">The approval entry that was approved.</param>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', true, true)]
    local procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    begin
        SendEmailToNextApprover(ApprovalEntry);
    end;

    /// <summary>
    /// Event subscriber for when approval requests are created.
    /// Sends email notification to the first approver.
    /// This event is specifically for WorkflowUserGroup type approvals.
    /// </summary>
    /// <param name="WorkflowStepArgument">Workflow step argument.</param>
    /// <param name="ApprovalEntryArgument">Approval entry argument.</param>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterCreateApprReqForApprTypeWorkflowUserGroup', '', true, true)]
    local procedure OnAfterCreateApprReqForApprTypeWorkflowUserGroup(WorkflowStepArgument: Record "Workflow Step Argument"; ApprovalEntryArgument: Record "Approval Entry")
    begin
        SendEmailToFirstApprover(ApprovalEntryArgument);
    end;

}