codeunit 52203487 "Workflow Email Notification"
{
    var
        HRNotificationHandler: Codeunit "HR Notification Handler";

    trigger OnRun()
    begin
    end;

    var
        IanSoftFactory: Codeunit IanSoftFactory;
        UserSetup: Record "User Setup";
        EmployeesHR: Record Employee;
        ActiveSession: Record "Active Session";
        EmailEntries: Record "Email Entries";


    [EventSubscriber(ObjectType::Codeunit, 1535, 'OnApproveApprovalRequest', '', false, false)]
    local procedure IanSendEmailToSubSequentApprover(var ApprovalEntry: Record "Approval Entry")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        ApproverName: Text;
        PayrollPeriods: Record "Payroll Periods";
        EvaluatedDate: Date;
        HRNotificationsHandler: Codeunit "HR Notification Handler";
        LeaveApplication: Record "leave Application";
    begin
        ApprovalEntryVar[1].Reset();
        ApprovalEntryVar[1].SetCurrentKey("Sequence No.");
        ApprovalEntryVar[1].SetRange("Document No.", ApprovalEntry."Document No.");
        ApprovalEntryVar[1].SetRange("Sequence No.", ApprovalEntry."Sequence No.");
        ApprovalEntryVar[1].SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");
        if ApprovalEntryVar[1].FindLast then
            SequenceNo := ApprovalEntryVar[1]."Sequence No." + 1;

        ApprovalEntryVar[2].Reset();
        ApprovalEntryVar[2].SetRange("Document No.", ApprovalEntry."Document No.");
        ApprovalEntryVar[2].SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");
        ApprovalEntryVar[2].SetRange("Sequence No.", SequenceNo);
        ApprovalEntryVar[2].SetFilter(ApprovalEntryVar[2].Status, '<>%1&<>%2&<>%3', ApprovalEntryVar[2].Status::Canceled, ApprovalEntryVar[2].Status::Rejected, ApprovalEntryVar[2].Status::Approved);
        if ApprovalEntryVar[2].FindSet then begin
            SenderName := '';
            SenderAddress := '';
            Subject := '';
            Body := '';
            repeat
                if EmployeesHR.Get(ApprovalEntry."Approver No") then begin
                    ApproverName := EmployeesHR."Full Name";
                end;
                if EmployeesHR.Get(ApprovalEntryVar[2]."Approver No") then begin
                    SenderAddress := EmployeesHR."Company E-Mail";
                    Recipients.Add(EmployeesHR."Company E-Mail");
                    ReceiverName := EmployeesHR."Full Name";
                end;
                case ApprovalEntry."Document Type" of
                    ApprovalEntry."Document Type"::"Leave Application":
                        begin
                            LeaveApplication.Reset();
                            LeaveApplication.SetRange("Application No", ApprovalEntryVar[2]."Document No.");
                            if LeaveApplication.FindFirst() then begin
                                //HRNotificationsHandler.SendLeaveApprovalRequestSupervisor(LeaveApplication."Application No", ApproverName, LeaveApplication."Employee Name", LeaveApplication."Leave Type Decription", LeaveApplication."Start Date", LeaveApplication."End Date", LeaveApplication."Days Applied", LeaveApplication."Reporting Date", ApproverEmail, 'hrcentral.integrity.go.ke');
                            end;
                        end;
                end;
                Subject := 'Approval Request';
                if IanSoftFactory.IanIsWebServiceUser(UserId) then
                    Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + ApproverName + ' Has approved a document of type ' + Format(ApprovalEntry."Document Type")
                           + ' and has been forwarded to you for further approval <br><br>' +
                           'Log click the link below and approve <br>' + Format('https://hrcentral.integrity.go.ke/approvals') +
                           '<br> This is a system generated message please do not reply to it' +
                           '<br>Regards'
                else begin
                    if not (ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::Payroll]) then
                        Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + ApproverName + ' Has approved a document of type ' + Format(ApprovalEntry."Document Type")
                               + ' and has been forwarded to you for further approval <br><br>' +
                               '<br> This is a system generated message please do not reply to it' +
                               '<br>Regards'
                    else begin
                        Evaluate(EvaluatedDate, ApprovalEntry."Document No.");
                        Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + ApproverName + ' Has approved the payroll of ' + Format(EvaluatedDate, 0, '<Month Text>-<Year4>') +
                               ' and has been forwarded to you for further approval <br><br>' +
                               '<br> This is a system generated message please do not reply to it' +
                               '<br>Regards';

                        UserSetup.Reset();
                        UserSetup.SetRange("Contract Management", true);
                        if UserSetup.FindFirst() then begin
                            repeat
                                if UserSetup."E-Mail" <> '' then
                                    Recipients.Add(UserSetup."E-Mail");
                            until UserSetup.Next = 0;
                        end;
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
                        exit;
                    end;
                end;
            until ApprovalEntryVar[2].Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseLeaveApplication, '', true, true)]
    local procedure MyProcedure(var LeaveApp: Record "Leave Application")
    var
        ApprovalEntry: Record "Approval Entry";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        LastApproverID: Code[70];
        ApproverName: Text;
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", LeaveApp."Application No");
        ApprovalEntry.SetCurrentKey("Sequence No.");
        ApprovalEntry.SetAscending("Sequence No.", true);
        IF ApprovalEntry.FindLast() then begin
            LastApproverID := ApprovalEntry."Approver ID";
        end;
        if UserSetup.Get(LastApproverID) then begin
            if Employee.Get(UserSetup."Employee No.") then begin
                ApproverName := Employee."Full Name";
            end;
        end;
        HRNotificationHandler.SendLeaveApprovedNotification(LeaveApp."Application No", EmployeesHR."Full Name", LeaveApp."Leave Type Decription", LeaveApp."Days Applied", ApproverName, LeaveApp."Reliever Name", LeaveApp."Start Date", LeaveApp."End Date", LeaveApp."Reporting Date", EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", OnSendLeaveAppForApproval, '', false, false)]
    local procedure IanSendEmailToEmployeeOnLeaveApproval(var LeaveApp: Record "leave Application")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        ApprovalEntry: Record "Approval Entry";
        ApproverID: Code[20];
        Usersetup: Record "User Setup";
        ApproverName: Text;
        Employee: Record Employee;
    begin
        if EmployeesHR.Get(LeaveApp."Employee No") then begin
            ApprovalEntry.Reset();
            ApprovalEntry.SetRange("Document No.", LeaveApp."Application No");
            ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
            ApprovalEntry.SetCurrentKey("Sequence No.");
            ApprovalEntry.SetAscending("Sequence No.", true);
            if ApprovalEntry.FindLast() then begin
                if Usersetup.Get(ApprovalEntry."Approver ID") then begin
                    if Employee.Get(Usersetup."Employee No.") then begin
                        ApproverName := Employee.FullName();
                    end;
                end;
            end;
            HRNotificationHandler.SendLeaveApplicationSubmittedNotification(LeaveApp."Application No", EmployeesHR."Full Name", LeaveApp."Leave Type Decription", LeaveApp."Reliever Name", EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/');
            // ReceiverName := EmployeesHR."Full Name";
            // Recipients.Add(EmployeesHR."Company E-Mail");
            // Subject := 'Leave Approval';
            // Body := 'Dear ' + EmployeesHR.FullName + ' <BR> Your Leave application of  <b>' + Format(LeaveApp."Leave Type Decription") +
            // '</b> Has been approved and your reliever is <b>'+Format(LeaveApp."Reliever Name")+'</b> <br>' ;
            //  Body += '<b> Leave Details:</b><br>';
            //        Body := Body + 'Leave Reference No: ' + LeaveApp."Reference No." + '<br>' +
            //     'Leave Type: ' + LeaveApp."Leave Type Decription" + '<br>' +
            //     'Leave Start Date: ' + Format(LeaveApp."Start Date") + '<br>' +
            //     'Leave Days: ' + Format(LeaveApp."Days Applied") + '<br>' +
            //     'Leave End Date: ' + Format(LeaveApp."End Date") + '<br>' +
            //     'Return Date: ' + format(LeaveApp."Return Date") + '<br><br>'+
            // IanSoftFactory.GetHRMailFooter(true);
            // IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
        end;
        IanSendEmailToRelieveronLeaveApproval(LeaveApp);
    end;

    local procedure IanSendEmailToRelieveronLeaveApproval(var LeaveApp: Record "leave Application")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        Employee: Record Employee;
    begin
        if EmployeesHR.Get(LeaveApp.Reliever) then begin
            HRNotificationHandler.SendLeaveRelieverApprovalRequest(LeaveApp."Application No", LeaveApp."Reliever Name", LeaveApp."Employee Name", LeaveApp."Leave Type Decription", LeaveApp."Start Date", LeaveApp."End Date", LeaveApp.Comments, EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/', LeaveApp."Days Applied");
            // ReceiverName := EmployeesHR."Full Name";
            // Recipients.Add(EmployeesHR."Company E-Mail");
            // Subject := 'Leave Approval';
            // Body := 'Dear ' + EmployeesHR.FullName + ' <BR> You have been assigned as a reliever for <b>' + Format(LeaveApp."Employee Name") +
            // '</b> who is on leave from <b>' + Format(LeaveApp."Start Date") + '</b> to <b>' + Format(LeaveApp."End Date") + '</b> <br>' +
            // 'Kindly ensure that you handle the assigned duties of the employee during this period as per the hand over notes below.<br>' +
            // '<b> Handover Notes:</b><br>' + LeaveApp.Comments + '<br><br>' +
            // IanSoftFactory.GetHRMailFooter(true);
            // IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterCreateApprReqForApprTypeWorkflowUserGroup', '', false, false)]
    local procedure IanSendEmailToFirstApprover(WorkflowStepArgument: record "Workflow Step Argument"; ApprovalEntryArgument: Record "Approval Entry")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        HumanResourcesSetup: Record "Human Resources Setup";
        UserIdSenderName: Text;
        Employee: Record Employee;
        PayrollPeriods: Record "Payroll Periods";
        EvaluatedDate: Date;
    begin
        if ApprovalEntryArgument."Sequence No." = 1 then begin
            if ApprovalEntryArgument."Approver ID" = UserId then
                exit;
            UserSetup.Get(ApprovalEntryArgument."Approver ID");
            if IanSoftFactory.IanIsWebServiceUser(UserId) then begin
                if EmployeesHR.Get(UserSetup."Employee No.") then begin
                    Recipients.Add(EmployeesHR."Company E-Mail");
                    ReceiverName := EmployeesHR."Full Name";
                end;
                UserSetup.Get(ApprovalEntryArgument."Sender ID");
                if Employee.Get(UserSetup."Employee No.") then
                    UserIdSenderName := Employee.FullName();
            end else begin
                if UserSetup.Get(ApprovalEntryArgument."Approver ID") then begin
                    if Employee.Get(UserSetup."Employee No.") then begin
                        Recipients.Add(Employee."Company E-Mail");
                        ReceiverName := Employee.FullName();
                    end;
                end;
                UserSetup.Get(ApprovalEntryArgument."Sender ID");
                if Employee.Get(UserSetup."Employee No.") then
                    UserIdSenderName := Employee.FullName();
            end;


            Subject := 'Approval Request';
            if IanSoftFactory.IanIsWebServiceUser(UserId) then
                Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + UserIdSenderName + ' has sent a document of type ' + Format(ApprovalEntryArgument."Document Type")
                       + ' for your approval <br><br>' +
                       'Click the link below to log in to ESS and approve <br>' + Format('https://hrcentral.integrity.go.ke/approvals') +
                       '<br> This is a system generated message please do not reply to it' +
                       '<br>Regards'
            else begin
                if not (ApprovalEntryArgument."Document Type" in [ApprovalEntryArgument."Document Type"::Payroll]) then begin
                    Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + UserIdSenderName + ' has sent a document of type ' + Format(ApprovalEntryArgument."Document Type")
                         + ' Kindly log in to the HRMIS Business central to approve. <br><br>' +
                         '<br> This is a system generated message please do not reply to it' +
                         '<br>Regards';
                end else begin
                    Evaluate(EvaluatedDate, ApprovalEntryArgument."Document No.");
                    //              PayrollPeriods.Reset();
                    //              PayrollPeriods.SETRANGE("Start Date",EvaluatedDate);
                    //              PayrollPeriods.findfirst();
                    Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + UserIdSenderName + ' has sent payroll of  ' + Format(EvaluatedDate, 0, '<Month Text>-<Year4>')
                           + ' for approval <br> Kindly log in to the HRMIS Business central to approve. <br><br>' +
                           '<br> This is a system generated message please do not reply to it' +
                           '<br>Regards';
                end;
            end;
            IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 1535, 'OnRejectApprovalRequest', '', false, false)]
    local procedure IanSendEmailOnRejectionOfApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        ApprovalCommentLine: Record "Approval Comment Line";
        leaveApplication: Record "leave Application";
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
        RequestHeader: Record "Request Header";
        TrainingApplication: Record "Training Application";
        JobRequisition: Record "Job Requisition";
    begin
        SenderName := '';
        SenderAddress := '';
        Subject := '';
        Body := '';
        if UserSetup.Get(ApprovalEntry."Sender ID") then begin
            Recipients.Add(UserSetup."E-Mail");
            EmployeesHR.Reset();
            EmployeesHR.SetRange("No.", UserSetup."Employee No.");
            if EmployeesHR.FindFirst() then begin
                ReceiverName := EmployeesHR."First Name" + ' ' + EmployeesHR."Last Name";
            end;
        end;
        if UserSetup.Get(ApprovalEntry."Approver ID") then begin
            EmployeesHR.Reset();
            EmployeesHR.SetRange("No.", UserSetup."Employee No.");
            if EmployeesHR.FindFirst() then begin
                SenderName := EmployeesHR."First Name" + ' ' + EmployeesHR."Last Name";
            end;
        end;
        //        ApprovalEntry.CALCFIELDS(Comment);
        //        IF ApprovalEntry.Comment=FALSE THEN
        //          ERROR('You must specify a rejection comment');
        ApprovalCommentLine.Reset();
        ApprovalCommentLine.SetCurrentKey("Entry No.");
        ApprovalCommentLine.SetAscending("Entry No.", true);
        ApprovalCommentLine.SetRange("Table ID", ApprovalEntry."Table ID");
        ApprovalCommentLine.SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");
        //ApprovalCommentLine.SETRANGE("Document No.")
        if not ApprovalCommentLine.FindLast() then
            //if ApprovalCommentLine.IsEmpty then
            Error('You must specify a rejection comment');

        Subject := 'Approval Rejection';
        Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + SenderName + ' Has Rejected Approval request of type ' + Format(ApprovalEntry."Document Type")
               + ' .<br><br><b>Reason For rejection : <br>' + Format(ApprovalCommentLine.Comment) +
               '<br><br>' + 'Click the link below to log in to ESS and ammend acordingly <br>' + Format('https://hrcentral.integrity.go.ke/') +
               '<br><br>Regards Human Resources';
        /*+' <br><br>This is a system generated message please do not replay to it';*/
        if ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::"Leave Application"] then begin
            if leaveApplication.Get(ApprovalCommentLine."Document No.") then begin
                leaveApplication."Rejection Comments" := ApprovalCommentLine.Comment;
                leaveApplication.Modify(true);
            end;
        end;
        if ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::"Overtime Application"] then begin
            if EmployeeOvertimeApplication.Get(ApprovalCommentLine."Document No.") then begin
                EmployeeOvertimeApplication."Rejection Comments" := ApprovalCommentLine.Comment;
                EmployeeOvertimeApplication.Modify(true);
            end;
        end;
        if ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::"Salary Advance"] then begin
            if RequestHeader.Get(ApprovalCommentLine."Document No.") then begin
                RequestHeader."Rejection Comments" := ApprovalCommentLine.Comment;
                RequestHeader.Modify(true);
            end;
        end;
        if ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::"Training Application"] then begin
            if TrainingApplication.Get(ApprovalCommentLine."Document No.") then begin
                TrainingApplication."Approval rejection Comments" += '\' + ApprovalCommentLine.Comment;
                TrainingApplication.Modify(true);
            end;
        end;
        if ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::"Job Requisition"] then begin
            if JobRequisition.Get(ApprovalCommentLine."Document No.") then begin
                JobRequisition."Rejection Comments" += '\' + ApprovalCommentLine.Comment;
                JobRequisition.Modify(true);
            end;
        end;
        IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
        //IanCreateEmailEntries(Recipients,Body,Subject,SenderName);        

    end;

    local procedure IanCreateEmailEntries(RecepientVar: Text; BodyVar: Text; SubjectVar: Text; SenderNameVar: Text)
    var
        UserSetup: Record "User Setup";
    begin
        EmailEntries.Reset();
        EmailEntries.Init;
        if not EmailEntries.FindLast then
            EmailEntries."Entry No." := 1
        else
            EmailEntries."Entry No." := EmailEntries."Entry No." + 1;

        EmailEntries.Recepient := RecepientVar;
        EmailEntries.Subject := SubjectVar;
        EmailEntries.Body := BodyVar;
        if UserSetup.Get(UserId) then
            EmailEntries.CC := UserSetup."E-Mail";
        EmailEntries."Email Type" := EmailEntries."Email Type"::Approval;
        EmailEntries."Date Sent" := 0D;
        EmailEntries."Time Sent" := 0T;
        EmailEntries.Insert;
    end;

    [EventSubscriber(ObjectType::Codeunit, 1535, 'OnRejectApprovalRequest', '', false, false)]
    local procedure IanSendEmailToSubPreviousApproverOnRejction(var ApprovalEntry: Record "Approval Entry")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
    begin
        ApprovalEntryVar[1].Reset();
        ApprovalEntryVar[1].SetCurrentKey("Sequence No.");
        ApprovalEntryVar[1].SetRange("Document No.", ApprovalEntry."Document No.");
        ApprovalEntryVar[1].SetRange("Sequence No.", ApprovalEntry."Sequence No.");
        ApprovalEntryVar[1].SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");
        ApprovalEntryVar[1].SetRange(Status, ApprovalEntryVar[1].Status::Approved);
        if ApprovalEntryVar[1].FindLast then
            SequenceNo := ApprovalEntryVar[1]."Sequence No." - 1;

        ApprovalEntryVar[2].Reset();
        ApprovalEntryVar[2].SetRange("Document No.", ApprovalEntry."Document No.");
        ApprovalEntryVar[2].SetRange("Record ID to Approve", ApprovalEntry."Record ID to Approve");
        ApprovalEntryVar[2].SetRange("Sequence No.", SequenceNo);
        if ApprovalEntryVar[2].FindSet then begin
            SenderName := '';
            SenderAddress := '';
            Subject := '';
            Body := '';
            repeat
                if UserSetup.Get(ApprovalEntryVar[2]."Approver ID") then begin
                    Recipients.Add(UserSetup."E-Mail");
                    EmployeesHR.Reset();
                    EmployeesHR.SetRange("No.", UserSetup."Employee No.");
                    if EmployeesHR.FindFirst() then begin
                        ReceiverName := EmployeesHR."First Name" + ' ' + EmployeesHR."Last Name";
                    end;
                end;
                if UserSetup.Get(ApprovalEntry."Approver ID") then begin
                    EmployeesHR.Reset();
                    EmployeesHR.SetRange("No.", UserSetup."Employee No.");
                    if EmployeesHR.FindFirst() then begin
                        SenderName := EmployeesHR."First Name" + ' ' + EmployeesHR."Last Name";
                        SenderAddress := UserSetup."E-Mail";
                    end;
                end;
                if EmployeesHR.Get(ApprovalEntryVar[2]."Approver No") then begin
                    SenderAddress := EmployeesHR."E-Mail";
                    Recipients.Add(EmployeesHR."Company E-Mail");
                end;
                Subject := 'Approval Request';
                Body := 'Dear ' + Format(ReceiverName) + ' <br><br> ' + SenderName + ' Has document a document of type ' + Format(ApprovalEntry."Document Type")
                       + ' that you had already approved, The document has been sent back to the user <br><br>' +
                       '<br> This is a system generated message please do not replay to it' +
                       '<br>Regards';
                //IanCreateEmailEntries(Recipients,Body,Subject,SenderName);
                IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
            until ApprovalEntryVar[2].Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleasRequestHeader', '', false, false)]
    local procedure IanSendEmailToEmployeeOnSalaryAdvanceApproval(var RequestHeader: Record "Request Header")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        AttachementFilePaths: Record "Attachement File Paths";
        FileName: Text;
        PortalReports: Codeunit "Portal Reports";
        ReportHeaderTemplate: Report "Salary Advance Print Out";
        RequestHeaderVar: Record "Request Header";
        Instr: InStream;
        AttachmentType: Option PDF,Excel,Word;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        DocStream: InStream;
        TempBlob: Codeunit "Temp Blob";
        Outs: OutStream;
        Emp: Record Employee;
        RecRef: RecordRef;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        fref: FieldRef;
    begin
        Clear(CCRecipients);
        Clear(BCCRecipients);
        Clear(ToRecipients);
        RequestHeaderVar.Reset();
        RequestHeaderVar.SetRange("No.", RequestHeader."No.");
        RequestHeaderVar.findfirst();
        // AttachementFilePaths.Get;
        // AttachementFilePaths.TestField("Appraisal Print Outs");
        //FileName := PortalReports.IanCreatePathWithVariable(AttachementFilePaths."Appraisal Print Outs") + RequestHeader."Employee No." + '' + 'SalaryAdvanceVoucher' + '.pdf';
        Clear(ReportHeaderTemplate);
        ReportHeaderTemplate.SetTableView(RequestHeaderVar);
        //ReportHeaderTemplate.SaveAsPdf(FileName);
        if EmployeesHR.Get(RequestHeader."Employee No.") then begin
            ReceiverName := EmployeesHR."First Name";
            ToRecipients.Add(EmployeesHR."Company E-Mail");
            Subject := 'Salary Advance Approval';
            Body := 'Dear ' + EmployeesHR.FullName + ' <BR> Your salary advance of  kshs' + Format(RequestHeader."Amount Requested") +
            ' Has been approved <br><br>Find attached voucher<br><br>' +
            ' This is a system generated E-mail, Please do not reply to it';
            //SMTPMail.AddAttachment(FileName, 'SalaryAdvanceVoucher.pdf');
            UserSetup.Reset();
            UserSetup.SetRange("Contract Management", true);
            if UserSetup.FindSet then begin
                repeat
                    if UserSetup."E-Mail" <> '' then
                        CCRecipients.Add(UserSetup."E-Mail");
                until UserSetup.Next = 0;
            end;
            //IanSoftFactory.IanSendEmailWithSingleAttachement(Recipients, Subject, Body, 'SalaryAdvanceVoucher', AttachmentType::PDF, Instr);
            //RecRef.GetTable(RequestHeader);
            recRef.Open(Database::"Request Header");
            fref := RecRef.field(1);
            fref.setrange(RequestHeader."No.");
            Mail.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
            TempBlob.CreateOutStream(Outs);
            Report.SaveAs(REPORT::"Salary Advance Print Out", '', ReportFormat::Pdf, Outs, RecRef);
            TempBlob.CreateInStream(DocStream);
            Mail.AddAttachment(StrSubstNo('%1 SalaryAdvanceVoucher.pdf', RequestHeader."No."), 'pdf', DocStream);
            if Email.Send(Mail) then begin
                RecRef.Close();
                exit;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseEmployeeExit', '', false, false)]
    local procedure IanSendEmailToEmployeeAndSupervisorOnExitApproval(var EmployeeExit: Record "Employee Exit")
    var
        Employee: Record Employee;
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: List of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        CC: Text;
        Supervisor: Code[20];
        UserSetup: Record "User Setup";
    begin
        if EmployeesHR.Get(EmployeeExit."Employee No") then begin
            ReceiverName := EmployeesHR."Full Name";
            Recipients.Add(EmployeesHR."Company E-Mail");
            Subject := 'Exit Approval';
            Body := 'Dear ' + EmployeesHR.FullName + ' <BR> Your exit request ' +
            ' has been approved <br>' +
            ' This is a system generated E-mail, Please do not reply to it';
            Supervisor := EmployeesHR."Manager No.";
        end;
        if Employee.Get(Supervisor) then
            CC := Employee."Company E-Mail";
        Recipients.add(CC);
        UserSetup.Reset();
        UserSetup.SetRange("Clearance Notification", true);
        if UserSetup.FindSet then
            repeat
                Recipients.Add(UserSetup."E-Mail");
            until UserSetup.Next = 0;
        IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::IanSoftFactory, 'IanOnAfterPostLeave', '', false, false)]
    local procedure IanSendEmailToHrOnSickLeaveApproval(LeaveApp: Record "leave Application")
    var
        ApprovalEntryVar: array[3] of Record "Approval Entry";
        SequenceNo: Integer;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: List of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        UserSetup: Record "User Setup";
        Employee: Record Employee;
    begin
        if LeaveApp."Leave Code" <> 'SCK' then
            exit;
        if EmployeesHR.Get(LeaveApp."Employee No") then begin
            ReceiverName := EmployeesHR."Full Name";
            Recipients.Add(EmployeesHR."Company E-Mail");
            Subject := 'Sick Leave';
            Body := 'Dear ' + EmployeesHR.FullName + ' <BR> ' +
            'You have been given a sick leave of  ' + Format(LeaveApp."Days Applied") +
            ' day(s) from ' + Format(LeaveApp."Start Date") + ' to ' + Format(LeaveApp."End Date") +
            ' <br>Wishing you a quick recovery<br>This is a system generated E-mail, Please do not reply to it' +
            '<br>Regards<br>Staff clinic';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
        end;

        if EmployeesHR.Get(LeaveApp."Employee No") then begin
            Employee.Get(EmployeesHR."Manager No.");
            ReceiverName := Employee.FullName();
            Recipients.Add(Employee."Company E-Mail");
            Subject := 'Sick Leave';
            Body := 'Dear ' + Employee.FullName + ' <BR> ' + Format(LeaveApp."Employee Name") +
            ' has been given a sick leave of  ' + Format(LeaveApp."Days Applied") +
            ' day(s) <br>' +
            ' This is a system generated E-mail, Please do not reply to it<br>' +
                  'Regards<br>' +
                  'Staff clinic';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
        end;

        UserSetup.Reset();
        UserSetup.SetRange("Contract Management", true);
        if UserSetup.FindSet then begin
            repeat
                if EmployeesHR.Get(UserSetup."Employee No.") then begin
                    ReceiverName := EmployeesHR."Full Name";
                    Recipients.add(EmployeesHR."Company E-Mail");
                    Subject := 'Sick Leave';
                    Body := 'Dear ' + EmployeesHR.FullName + ' <BR> ' + Format(LeaveApp."Employee Name") +
                    ' has been given a sick leave of  ' + Format(LeaveApp."Days Applied") +
                    ' day(s) <br>' +
                    ' This is a system generated E-mail, Please do not reply to it<br>' +
                    'Regards<br>' +
                    'Staff clinic';
                    IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
                end;
            until UserSetup.Next = 0;
        end;
    end;
}

