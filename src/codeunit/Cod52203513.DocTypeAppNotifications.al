codeunit 52203520 "DocTypeEmailNotification"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', true, true)]
    local procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    begin
        SendEmailToNextApprovers(ApprovalEntry."Record ID to Approve", ApprovalEntry."Table ID");
    end;

    procedure SendEmailToNextApprovers(RecordId: RecordId; TableID: Integer)
    var
        LeaveApplication: Record "Leave Application";
        TrainingNeed: Record "Training Need";
        Appraisal: Record "Appraisal Header";
        ApprovalEntry: Record "Approval Entry";
        UserSetup: Record "User Setup";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Recipient: List of [Text];
        Subject: Text;
        Body: Text;
        NextApproverID: Code[50];
        DocumentNo: Code[20];
        EmployeeNo: Code[20];
        PayrollPeriods: Record "Payroll Periods";
    begin
        // Ensure there is an approval entry for the record
        ApprovalEntry.SetRange("Table ID", TableID);
        ApprovalEntry.SetRange("Record ID to Approve", RecordId);
        if not ApprovalEntry.FindFirst() then
            Error('No approval entry found for Record ID %1.', RecordId);

        // Prepare email content based on document type
        case TableID of
            Database::"Leave Application":
                begin
                    if LeaveApplication.Get(RecordId) then begin
                        DocumentNo := LeaveApplication."Application No";
                        EmployeeNo := LeaveApplication."Employee No";

                        Subject := StrSubstNo('Leave Application %1 for Approval', DocumentNo);
                        Body := StrSubstNo(
                            'Dear Approver,<br><br>You have a new leave application (%1) from %2 (%3).<br>Leave Type: %4<br>Start Date: %5<br>End Date: %6<br><br>Please log in to Business Central to review and approve.<br><br>Regards,<br>Business Central',
                            DocumentNo,
                            LeaveApplication."Employee Name",
                            EmployeeNo,
                            LeaveApplication."Leave Type Decription",
                            Format(LeaveApplication."Start Date", 0, 4),
                            Format(LeaveApplication."End Date", 0, 4));
                    end else
                        Error('Leave Application with Record ID %1 not found.', RecordId);
                end;

            Database::"Payroll Periods":
                begin
                    if PayrollPeriods.Get(RecordId) then begin
                        DocumentNo := Format(PayrollPeriods."Start Date");

                        Subject := StrSubstNo('Payroll %1 for Approval', DocumentNo);
                        Body := StrSubstNo(
                            'Dear Approver,<br><br>You have a new payroll approval (%1).<br>Please log in to Business Central to review and approve.<br><br>Regards,<br>Business Central',
                            Format(PayrollPeriods."Start Date", 0, 4));
                    end else
                        Error('Payroll Period with Record ID %1 not found.', RecordId);
                end;

            Database::"Training Need":
                begin
                    if TrainingNeed.Get(RecordId) then begin
                        DocumentNo := TrainingNeed."Document No";
                        EmployeeNo := TrainingNeed."Employee No";

                        Subject := StrSubstNo('Training Need Request %1 for Approval', DocumentNo);
                        Body := StrSubstNo(
                            'Dear Approver,<br><br>You have a new training need request (%1) for employee %2.<br><br>Please log in to Business Central to review and approve.<br><br>Regards,<br>Business Central',
                            DocumentNo,
                            EmployeeNo);
                    end else
                        Error('Training Need with Record ID %1 not found.', RecordId);
                end;

            Database::"Appraisal Header":
                begin
                    if Appraisal.Get(RecordId) then begin
                        DocumentNo := Appraisal."Appraisal No";
                        EmployeeNo := Appraisal."Employee No";

                        Subject := StrSubstNo('Appraisal %1 for Approval', DocumentNo);
                        Body := StrSubstNo(
                            'Dear Approver,<br><br>You have a new appraisal request (%1) for employee %2.<br><br>Please log in to Business Central to review and approve.<br><br>Regards,<br>Business Central',
                            DocumentNo,
                            EmployeeNo);
                    end else
                        Error('Appraisal with Record ID %1 not found.', RecordId);
                end;

            else
                Error('Unsupported document type for Table ID %1.', TableID);
        end;

        // Notify the next approver(s)
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Table ID", TableID);
        ApprovalEntry.SetRange("Record ID to Approve", RecordId);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Sequence No.", GetNextSequenceNo(RecordId, TableID));

        if ApprovalEntry.FindSet() then begin
            repeat
                NextApproverID := ApprovalEntry."Approver ID";

                if UserSetup.Get(NextApproverID) then begin
                    if UserSetup."E-Mail" <> '' then begin
                        Recipient.RemoveRange(1, Recipient.Count); // Clear recipient list
                        Recipient.Add(UserSetup."E-Mail");

                        EmailMessage.Create(Recipient, Subject, Body, true); // HTML format
                        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Default) then
                            LogError('Failed to send email to %1.', UserSetup."E-Mail");
                    end else
                        LogError('Email address not configured for user %1.', NextApproverID);
                end else
                    LogError('Approver %1 not found in User Setup.', NextApproverID);
            until ApprovalEntry.Next() = 0;
        end;
        //  else
        //     LogError('No further approvers found for Record ID %1.', Format(RecordId));
    end;

    procedure GetNextSequenceNo(RecordId: RecordId; TableID: Integer): Integer
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.SetRange("Table ID", TableID);
        ApprovalEntry.SetRange("Record ID to Approve", RecordId);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);

        if ApprovalEntry.FindLast() then
            exit(ApprovalEntry."Sequence No." + 1)
        else
            exit(1); // First approver in the chain
    end;

    local procedure LogError(ErrorMessage: Text; Param: Text)
    var
        LogText: Text;
    begin
        LogText := StrSubstNo(ErrorMessage, Param);
        Error(LogText); // Changed to Error to ensure visibility in production
    end;
}