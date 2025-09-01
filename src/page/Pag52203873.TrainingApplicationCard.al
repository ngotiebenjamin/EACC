page 52203873 "Training Application Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Training Application";


    layout
    {
        area(content)
        {
            group(General)
            {
                field("Application No"; Rec."Application No")
                {
                    Editable = false;
                    ApplicationArea = all;
                }

                field("Date of Application"; Rec."Date of Application")
                {
                    Editable = true;
                    ApplicationArea = all;
                }
                field("Training Calender"; Rec."Training Calender")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Training Need"; Rec."Training Need")
                {
                    Editable = true;
                    ApplicationArea = all;
                }
                field("Training Need Description"; Rec."Training Need Description")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                   // Editable = false;
                    ApplicationArea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Job Group"; Rec."Job Group")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                  //  Editable = false;
                    ApplicationArea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Training Title"; Rec."Training Title")
                {
                    ApplicationArea = all;
                }
                field("Training Objective"; Rec."Training Objective")
                {
                    ApplicationArea = all;
                }
                field("Training Source"; Rec."Training Source")
                {
                    ApplicationArea = all;
                }
                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                }
                field("Training Type Name"; Rec."Training Type Name")
                {
                    Applicationarea = all;
                }
                field("Training Category Name"; Rec."Training Category Name")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Training Mode"; Rec."Training Mode")
                {
                    Applicationarea = all;
                }
                field(Period; Rec.Period)
                {
                    Visible = false;
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Expected Cost"; Rec."Expected Cost")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Trainer; rec.Trainer)
                {
                    Editable = false;
                    ApplicationArea = all;
                }

                field("Training Start Date"; Rec."Training Start Date")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Venue; Rec.Venue)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("CPD Approved Cost"; Rec."CPD Approved Cost")
                {
                    Applicationarea = all;
                }
                field("Extra Cost";Rec."Extra Cost")
                {
                    ApplicationArea = All;
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    Applicationarea = all;
                }
                field("Supervisor One"; Rec."Supervisor One")
                {
                    Applicationarea = all;
                }
                field("Manager Name"; Rec."Manager Name")
                {
                    Applicationarea = all;
                }
                field("Approval rejection Comments"; Rec."Approval rejection Comments")
                {
                    Applicationarea = all;
                }


                field("Recomended Action"; Rec."Recomended Action")
                {
                    Applicationarea = all;
                }
                field("HRO Comments"; Rec."HRO Comments")
                {
                    Applicationarea = all;
                   // Visible = false;
                }
                field("Supervisor One Comments"; Rec."Supervisor One Comments")
                {
                    Applicationarea = all;
                }
                field("Supervisor One Rejection Comment"; Rec."SupervisorOne RejectionComment")
                {
                    Applicationarea = all;
                }
                field("Allowed To Exceed Amount"; Rec."Allowed To Exceed Amount")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Reason For Training"; Rec."Reason For Training")
                {
                    Applicationarea = all;
                }
                field("Approval Entries";Rec."Approval Entries")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
            part(Training_Cost_Breakdown; "Training Cost Breakdown")
            {
                ApplicationArea = all;
                SubPageLink = "Application No" = FIELD("Application No");
            }
        }
         area(factboxes)
        {
           
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::"Training Application"),
                "Document Type" = const("Training Application"),
                              "No." = field("Application No");
            }
             systempart(Control1900383207; Links)
            {
                ApplicationArea = all;
              
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = all;
                Visible = true;
            }

        }
    }

    actions
    {
        area(Navigation)
        {
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendApprovalVisible;

                trigger OnAction()
                begin
                    if Rec."Exceeds Expected Trainees" then
                        Error('The training slots are already exhausted');
                    if not Confirm('Are you sure you want to send training application for approval?') then
                        exit;

                    if Rec.Status = Rec.Status::New then begin
                        if ApprovalsMgmtCust.CheckTrainingApplicationApprovalsWorkflowEnabled(Rec) then
                            ApprovalsMgmtCust.OnSendTrainingApplicationForApproval(Rec);
                        CurrPage.Close();
                    end;

                    if Rec.Status = Rec.Status::Approved then begin
                        HrTrainingManagement.IanSendTrainingForApprovaLineManager(Rec."Application No", '');
                        CurrPage.Close();
                    end;

                    if Rec.Status = Rec.Status::"Supervisor One" then begin
                        HrTrainingManagement.IanSendInductionForApprovalHRO(Rec."Application No", '');
                        CurrPage.Close();
                    end;
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = CancelApprovalVisisble;

                trigger OnAction()
                begin


                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;

                    if ApprovalsMgmtCust.CheckTrainingApplicationApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnCancelTrainingApplicationApprovalRequest(Rec);
                    CurrPage.Close();
                end;
            }
            action("&Approvals")
                {
                    ApplicationArea = Basic;
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
            action(Attachments)
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                Image = Attach;
                Promoted = true;
                Visible = false;
                PromotedCategory = Category9;
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    RecRef.GetTable(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RunModal;
                end;
            }
            action("Confirm Attendance")
            {
                Image = Confirm;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to confirm attendance?') then
                        exit;

                    //HrTrainingManagement.IanOnConfirmAttendance(Rec);
                    CurrPage.Close();
                end;
            }
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Approve the requested changes.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Approve the document?') then
                        exit;
                    ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close();
                end;
            }
            action(Reject)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Reject the approval request.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Reject the document?') then
                        exit;
                    ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close;
                end;
            }
            action(Delegate)
            {
                ApplicationArea = All;
                Caption = 'Delegate';
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Delegate the approval to a substitute approver.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Approve the document?') then
                        exit;
                    ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close();
                end;
            }
            action(Comment)
            {
                ApplicationArea = All;
                Caption = 'Comments';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View or add comments for the record.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalsMgmt.GetApprovalComment(Rec);
                end;
            }
            action("Cancel Application")
            {
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to cancel training application') then
                        exit;

                    Rec.Status := rec.Status::Rejected;
                    Rec.Modify();

                    TrainingPlanLines.Reset();
                    TrainingPlanLines.SetRange("Calender Code", Rec."Training Calender");
                    TrainingPlanLines.SetRange("Training Need", Rec."Training Need");
                    if TrainingPlanLines.FindFirst() then begin
                        TrainingPlanLines."No. of Applications" += -1;
                        TrainingPlanLines.Modify(true);
                    end;

                    Message('Successfully cancelled');
                    CurrPage.Close();
                end;
            }
            action("Award Letter")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Text00001: Label 'Send Via Mail,Preview,Cancel';
                    SelectedOption: Integer;
                    Employee: Record Employee;
                    AttachementFilePaths: Record "Attachement File Paths";
                    EmployeeInductionHeader: Record "Employee Induction Header";
                    FileName: Text;
                    PortalReports: Codeunit "Portal Reports";
                    ProbationConfirmationLetter: Report "Training Award Letter";
                    SenderAddress: Text;
                    SenderName: Text;
                    Recipient: Text;
                    Subject: Text;
                    Body: Text;
                    UserSetup: Record "User Setup";
                    RecRef: RecordRef;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        fref: FieldRef;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Outs: OutStream;
        DocStream: InStream;
        TempBlob: Codeunit "Temp Blob";
                begin
                      Clear(CCRecipients);
        Clear(BCCRecipients);
        Clear(ToRecipients);
                    Rec.TestField(Status, Rec.Status::Approved);
                    SelectedOption := StrMenu(Text00001, 3, 'How do you wish to proceed?');
                    if SelectedOption = 2 then begin
                        TrainingApplication.Reset();
                        TrainingApplication.SetRange("Application No", Rec."Application No");
                        REPORT.Run(Report::"Training Applications", true, false, TrainingApplication);
                    end;

                    if SelectedOption = 1 then begin
                        Employee.Get(Rec."Employee No");
                        AttachementFilePaths.Get;
                        AttachementFilePaths.TestField("Appraisal Print Outs");
                        Employee.Reset();
                        Employee.SetRange("No.", Rec."Employee No");
                        if Employee.FindFirst() then begin
                            FileName := PortalReports.IanCreatePathWithVariable(AttachementFilePaths."Appraisal Print Outs") + Rec."Employee No" + '' + 'NewConfirmationReport' + '.pdf';
                            Clear(ProbationConfirmationLetter);
                            ProbationConfirmationLetter.SetTableView(Employee);
                            //ProbationConfirmationLetter.SaveAsPdf(FileName);
                            Recipient := Employee."Company E-Mail";
                            Subject := 'Induction Completion';
                            Body := 'Dear ' + Format(Employee."First Name") + ',<br><br>I hope this email finds you well.<br><br>' +
                            'Following the completion of your induction, we are pleased to inform you that you have been certified ' + '<br><br>' +
                            'Attached please find the Induction completion certificate.<br><br>' +
                            'Please signify your acceptance by signing the attached certificate and submitting a copy to HR by close of business tomorrow.' +
                            '<br><br>We look forward to your valuable contributions and wish you the best in your new post.<br><br>' +
                            'Regards,<br>Human Resource Department.';
                            // SMTPMail.CreateMessage(SenderName, SenderAddress, Recipient, Subject, Body, true);
                            // SMTPMail.AddAttachment(FileName, 'CompletionCert.pdf');
                            ToRecipients.Add(Recipient);
                            UserSetup.Reset();
                            UserSetup.SetRange("Perfomance Management", true);
                            if UserSetup.FindSet then begin
                                repeat
                                // SMTPMail.AddCC(UserSetup."E-Mail");
                                CCRecipients.Add(UserSetup."E-Mail");
                                until UserSetup.Next = 0;
                            end;
                            Clear(RecRef);
                             Mail.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
            TempBlob.CreateOutStream(Outs);
            //RecRef.GetTable(OvertimeApplication);
            recRef.Open(Database::"Training Application");
            fref := RecRef.field(1);
            fref.setrange(Rec."Application No");
            Report.SaveAs(Report::"Overtime Summary Template", '', ReportFormat::Pdf, Outs, RecRef);
            TempBlob.CreateInStream(DocStream);
            Mail.AddAttachment(StrSubstNo('%1 Training Application.pdf', Rec."Application No"), 'pdf', DocStream);
            Email.Send(Mail);
                recRef.Close();
                            //IanSoftFactory.IanSendEmailWithSingleAttachement(SenderName,SenderAddress,Recipient,subject,Body,FileName,'Probation confirmation Letter');
                        end;
                    end;

                    if SelectedOption = 3 then
                        exit;
                end;
            }
            action("Send To Line Manager")
            {
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendToLineVisible;
                Caption = 'Send To supervisor';

                trigger OnAction()
                begin

                    if not Confirm('Are you sure you want to send training application to line manager?') then
                        exit;

                    HrTrainingManagement.IanSendTrainingForApprovaLineManager(Rec."Application No", '');
                    CurrPage.Close();
                end;
            }
            action("Send To Human Resources")
            {
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendToHrVisible;

                trigger OnAction()
                begin

                    if not Confirm('Are you sure you want to send training application to Human Resources?') then
                        exit;

                    HrTrainingManagement.IanSendInductionForApprovalHRO(Rec."Application No", '');
                    CurrPage.Close();
                end;
            }
            action("Close Training")
            {
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = CloseVisible;
                Caption = 'Approve Training Application';

                trigger OnAction()
                begin

                    if not Confirm('Are you sure you want to Approve training application?') then
                        exit;

                    HrTrainingManagement.IanApproveTraining(Rec."Application No", '');
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ConfirmVisible := false;
        SendToHrVisible := false;
        SendToLineVisible := false;
        CloseVisible := false;
        SendApprovalVisible := false;
        CancelApprovalVisisble := false;
        // if rec.Status in [rec.Status::New] then
        //     SendApprovalVisible := true;
        if rec.Status in [rec.Status::"Pending Approval"] then
            CancelApprovalVisisble := true;
        if rec.Status in [rec.Status::Approved] then
            ConfirmVisible := true;
        if rec.Status in [rec.Status::New] then
            SendToLineVisible := true;
        if rec.Status in [rec.Status::"Supervisor One"] then
            SendToHrVisible := true;
        if rec.Status in [rec.Status::HRO] then
            CloseVisible := true;
    end;

    trigger OnOpenPage()
    begin
        ConfirmVisible := false;
        SendToHrVisible := false;
        SendToLineVisible := false;
        CloseVisible := false;
        SendApprovalVisible := false;
        CancelApprovalVisisble := false;
        if Rec.Status in [Rec.Status::New] then
            SendApprovalVisible := true;
        if Rec.Status in [Rec.Status::"Pending Approval"] then
            CancelApprovalVisisble := true;
        if Rec.Status in [Rec.Status::Approved] then
            ConfirmVisible := true;
        if Rec.Status in [Rec.Status::Approved] then
            SendToLineVisible := true;
        if Rec.Status in [Rec.Status::"Supervisor One"] then
            SendToHrVisible := true;
        if Rec.Status in [Rec.Status::HRO] then
            CloseVisible := true;
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        HrTrainingManagement: Codeunit "Hr Training Management";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        TrainingPlanLines: Record "Training Plan Lines";
        ConfirmVisible: Boolean;
        SendToLineVisible: Boolean;
        SendToHrVisible: Boolean;
        CloseVisible: Boolean;
        SendApprovalVisible: Boolean;
        CancelApprovalVisisble: Boolean;
        TrainingApplication: Record "Training Application";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

