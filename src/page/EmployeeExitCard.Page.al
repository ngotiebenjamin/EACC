page 52203534 "Employee Exit Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Employee Exit";

    layout
    {
        area(content)
        {
            group("Employee Details")
            {
                field("Exit No"; Rec."Exit No")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Payroll Grade"; Rec."Payroll Grade")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
            }
            group("Exit Details")
            {
                field("Interview Conducted By"; Rec."Interview Conducted By")
                {
                    Applicationarea = all;
                }
                field("Reason For Exit"; Rec."Reason For Exit")
                {
                    MultiLine = false;
                    ApplicationArea = all;
                }
                field("Reason Description"; Rec."Reason Description")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Applicationarea = all;
                }
                field("Date Of Notice"; Rec."Date Of Notice")
                {
                    Applicationarea = all;
                }
                field("Date of Exit"; Rec."Date of Exit")
                {
                    Applicationarea = all;
                }
                field("Expiry of Notice"; Rec."Expiry of Notice")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Date of Exit Interview"; Rec."Date of Exit Interview")
                {
                    Applicationarea = all;
                }
                field("Notice Fully Served"; Rec."Notice Fully Served")
                {
                   // Editable = false;
                    ApplicationArea = all;
                }
                field("Reasons For Not Serving Notice"; Rec."Reasons For Not Serving Notice")
                {
                    Applicationarea = all;
                }
                field("Waive Notice"; Rec."Waive Notice")
                {
                    Applicationarea = all;
                }
            }
            part("Fianl Dues Calculation"; "Final Dues Calculations")
            {
                ApplicationArea = all;
                Editable = true;
                SubPageLink = "Exit No" = FIELD("Exit No");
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
                Visible = SendApprovalRequestVisible;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField("Date of Exit");
                    Rec.TestField("Reason For Exit");
                    Rec.TestField("Employee No");
                    if Rec."Notice Fully Served" in [Rec."Notice Fully Served"::No] then
                        Rec.TestField("Reasons For Not Serving Notice");
                    if not Confirm('Are you sure you want to send it for approval?') then
                        exit;

                    if ApprovalsMgmtCust.CheckEmployeeExitApprovalsWorkflowEnabled(Rec) then begin
                        ApprovalsMgmtCust.OnSendEmployeeExitForApproval(Rec);

                    end;
                    CurrPage.Close();
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = CancelApprovalRequestVisible;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;

                    if ApprovalsMgmtCust.CheckEmployeeExitApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnCancelEmployeeExitApprovalRequest(Rec);
                    CurrPage.Close();
                end;
            }
              action("Approval Entries")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                  ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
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
            action("Final Dues Report")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.SetFilter("Exit No", '=%1', Rec."Exit No");
                    REPORT.Run(Report::"Employee Exit Final Dues", true, false, Rec);
                end;
            }
            action("Generate Clearance Form")
            {
                Image = Form;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to generate employee exit form?') then
                        exit;

                    Message('Form No %1 has been generated ', EmployeeExitManagement.IanGenerateClearanceForm(Rec));
                end;
            }
            action("Contract Details")
            {
                Image = ContractPayment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Employee Contract Details";
                RunPageLink = "Employee No" = FIELD("Employee No");
            }
            action("Resignation Acceptance Letter 1")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    Employee.Reset();
                    Employee.SetRange("No.", Rec."Employee No");
                    if Employee.FindFirst() then begin
                        if Rec."Notice Fully Served" in [Rec."Notice Fully Served"::Yes] then begin
                            REPORT.Run(Report::"Resignation Acceptance Notice", true, false, Employee);
                        end;
                        if Rec."Notice Fully Served" in [Rec."Notice Fully Served"::No] then begin
                            REPORT.Run(Report::"Resignation Acceptance", true, false, Employee);
                        end;
                    end;
                end;
            }
            action("Transfer To Payroll")
            {
                Image = TransferFunds;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = ShowOnAfterApproval;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    if not Confirm('Are you sure you want to transfer payments to payroll?') then
                        exit;

                    FinalDuesCalculation.Reset();
                    FinalDuesCalculation.SetRange("Employee No.", Rec."Employee No");
                    FinalDuesCalculation.SetRange("Exit No", Rec."Exit No");
                    FinalDuesCalculation.SetRange("Include in Payment", true);
                    if FinalDuesCalculation.FindSet then begin
                        repeat
                            if FinalDuesCalculation.Description = 'Leave Balance Payment' then begin
                                PayrollTransactionCode.Reset();
                                PayrollTransactionCode.SetRange("P10 Allowance Type", PayrollTransactionCode."P10 Allowance Type"::Leave);
                                if PayrollTransactionCode.FindFirst() then begin
                                    PayrollEmployeeTransaction.Init;
                                    PayrollEmployeeTransaction.Validate("Employee Code", Rec."Employee No");
                                    PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
                                    PayrollEmployeeTransaction.Validate(Amount, FinalDuesCalculation.Amount);
                                    PayrollEmployeeTransaction.Insert;
                                end;
                            end;

                            if FinalDuesCalculation.Description = 'Gratuity' then begin
                                PayrollTransactionCode.Reset();
                                PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::Gratuity);
                                if PayrollTransactionCode.FindFirst() then begin
                                    PayrollEmployeeTransaction.Init;
                                    PayrollEmployeeTransaction.Validate("Employee Code", Rec."Employee No");
                                    PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
                                    PayrollEmployeeTransaction.Validate(Amount, FinalDuesCalculation.Amount);
                                    PayrollEmployeeTransaction.Insert;
                                end;
                            end;

                            if FinalDuesCalculation.Description = 'Notice Penalty' then begin
                                PayrollTransactionCode.Reset();
                                PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::"Final Payment");
                                if PayrollTransactionCode.FindFirst() then begin
                                    PayrollEmployeeTransaction.Init;
                                    PayrollEmployeeTransaction.Validate("Employee Code", Rec."Employee No");
                                    PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
                                    PayrollEmployeeTransaction.Validate(Amount, FinalDuesCalculation.Amount);
                                    PayrollEmployeeTransaction.Insert;
                                end;
                            end;
                        until FinalDuesCalculation.Next = 0;
                    end;


                    ExitClearanceForm.Reset();
                    ExitClearanceForm.SetRange("Employee No", Rec."Employee No");
                    ExitClearanceForm.SetRange("Exit No", Rec."Exit No");
                    if ExitClearanceForm.FindFirst() then begin
                        ExitClearanceForm.CalcFields("Lab Unpaid");
                        ExitClearanceForm.CalcFields("Library Unpaid");
                        ExitClearanceForm.CalcFields("Security Uncleared Item");
                        ExitClearanceForm.CalcFields("Ict Unpaid");
                        ExitClearanceForm.CalcFields("Archives Uncleared Items");
                        ExitClearanceForm.CalcFields("Payroll Uncleared Items");
                        ExitClearanceForm.CalcFields("Personal Account Uncleared");
                        ExitClearanceForm.CalcFields("Training Dues");
                        TotalUncleared := ExitClearanceForm."Lab Unpaid" + ExitClearanceForm."Library Unpaid" + ExitClearanceForm."Security Uncleared Item" +
                                        ExitClearanceForm."Ict Unpaid" + ExitClearanceForm."Archives Uncleared Items" + ExitClearanceForm."Payroll Uncleared Items" +
                                        ExitClearanceForm."Personal Account Uncleared" + ExitClearanceForm."Training Dues";
                        PayrollTransactionCode.Reset();
                        PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::"Uncleared Items");
                        if PayrollTransactionCode.FindFirst() then begin
                            PayrollEmployeeTransaction.Init;
                            PayrollEmployeeTransaction.Validate("Employee Code", Rec."Employee No");
                            PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
                            PayrollEmployeeTransaction.Validate(Amount, TotalUncleared);
                            if TotalUncleared > 0 then
                                PayrollEmployeeTransaction.Insert;
                        end;
                    end;
                end;
            }
            action("Resignation Acceptance Letter")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //TESTFIELD("Probation Extended",TRUE);
                    //TESTFIELD("Probation Recomended Action","Probation Recomended Action"::"Extend Probation");
                    SelectedOption := StrMenu(Text00001, 3, 'How do you wish to proceed?');
                    if SelectedOption = 2 then begin
                        if rec."Notice Fully Served" in [rec."Notice Fully Served"::Yes] then begin
                            Employee.Reset();
                            Employee.SetRange("No.", Rec."Employee No");
                            REPORT.Run(Report::"Resignation Acceptance Notice", true, false, Employee);
                        end;
                        if rec."Notice Fully Served" in [rec."Notice Fully Served"::No] then begin
                            Employee.Reset();
                            Employee.SetRange("No.", rec."Employee No");
                            REPORT.Run(Report::"Resignation Acceptance", true, false, Employee);
                        end;
                    end;

                    if SelectedOption = 1 then begin
                        Employee.Get(Rec."Employee No");
                        AttachementFilePaths.Get;
                        AttachementFilePaths.TestField("Appraisal Print Outs");
                        Employee.Reset();
                        Employee.SetRange("No.", Rec."Employee No");
                        if Employee.FindFirst() then begin
                            FileName := PortalReports.IanCreatePathWithVariable(AttachementFilePaths."Appraisal Print Outs") + Rec."Employee No" + '' + 'Resignation Letter' + '.pdf';
                            // if Rec."Notice Fully Served" in [Rec."Notice Fully Served"::No] then begin
                            //     Clear(ResignationAcceptance);
                            //     ResignationAcceptance.SetTableView(Employee);
                            //     ResignationAcceptance.SaveAsPdf(FileName);
                            //     REPORT.SaveAsPdf(REPORT::"Resignation Acceptance", FileName, Employee);
                            // end;
                            // if Rec."Notice Fully Served" in [Rec."Notice Fully Served"::Yes] then begin
                            //     Clear(ResignationAcceptanceNotice);
                            //     ResignationAcceptanceNotice.SetTableView(Employee);
                            //     ResignationAcceptanceNotice.SaveAsPdf(FileName);
                            //     REPORT.SaveAsPdf(REPORT::"Resignation Acceptance Notice", FileName, Employee);
                            // end;
                            Recipient := Employee."E-Mail";
                            subject := 'Resignation Acceptance';
                            Body := 'Hello ' + Format(Rec."Employee Name") +
                                  '<br> Below is an attached resignation acceptance letter ' +
                                  '<br> If any other clarification is needed, kindly contact HR ' +
                                  '<br> Regards';
                            //IanSoftFactory.IanSendEmailWithSingleAttachement(Recipient, subject, Body, FileName, 'Resignation Letter');
                        end;
                    end;

                    if SelectedOption = 3 then
                        exit;
                end;
            }
            action("Cerificate of Service")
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
                    ProbationConfirmationLetter: Report "Certificate of Service";
                    SenderAddress: Text;
                    SenderName: Text;
                    Recipient: list of [Text];
                    Subject: Text;
                    Body: Text;
                    RecRef: RecordRef;
                    TempBlob: Codeunit "Temp Blob";
                    outStreamReport: OutStream;
                    inStreamReport: InStream;
                    UserSetup: Record "User Setup";
                begin

                    Rec.TestField(Status, Rec.Status::Approved);
                    SelectedOption := StrMenu(Text00001, 3, 'How do you wish to proceed?');
                    if SelectedOption = 2 then begin
                        Employee.Reset();
                        Employee.SetRange("No.", Rec."Employee No");
                        REPORT.Run(Report::"Certificate of Service", true, false, Employee);
                    end;

                    if SelectedOption = 1 then begin
                        Employee.Get(Rec."Employee No");
                        AttachementFilePaths.Get;
                        AttachementFilePaths.TestField("Appraisal Print Outs");
                        Employee.Reset();
                        Employee.SetRange("No.", Rec."Employee No");
                        if Employee.FindFirst() then begin
                            RecRef.GetTable(Employee);
                            TempBlob.CreateOutStream(outStreamReport);
                            TempBlob.CreateInStream(inStreamReport);
                            FileName := PortalReports.IanCreatePathWithVariable(AttachementFilePaths."Appraisal Print Outs") + Rec."Employee No" + '' + 'NewConfirmationReport' + '.pdf';
                            Clear(ProbationConfirmationLetter);
                            ProbationConfirmationLetter.SetTableView(Employee);
                            //ProbationConfirmationLetter.SaveAsPdf(FileName);
                            Recipient.add(Employee."E-Mail");
                            Subject := 'Certificate of Service';
                            Body := 'Dear ' + Format(Employee."First Name") + ',<br><br>I hope this email finds you well.<br><br>' +
                            'Following the completion of your clearance process.' + '<br><br>' +
                            'Attached please find the clearance certificate.<br><br>' +
                            'We wish you all the best in your future endeavours<br><br>' +
                            'Regards,<br>Human Resource Department.';
                            UserSetup.Reset();
                            UserSetup.SetRange("Notify on Contract Renewal", true);
                            if UserSetup.FindSet then begin
                                repeat
                                    Recipient.Add(UserSetup."E-Mail");
                                until UserSetup.Next = 0;
                            end;
                            IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
                        end;
                    end;

                    if SelectedOption = 3 then
                        exit;
                end;
            }
            action(Nullify)
            {
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                EmployeeExitManagement: Codeunit "Employee Exit Management";
                begin
                    if not Confirm('Are you sure you want to nullify?') then
                        exit;
                        
                    EmployeeExitManagement.IanNullifyEmployeeExit(Rec);
                end;
            }
            action(Restore)
            {
                Image = Restore;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to restore?') then
                        exit;

                    Rec.Status := Rec.Status::New;
                    if Rec.Modify then
                        Message('Successfully restored');
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        PostingDetailsVisible: Boolean;
        ApprovedEditable: Boolean;
        RequestForOtherEditable: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
        RequestLines: Record "Request Lines";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        GLAccount: Record "G/L Account";
        EmployeeExitManagement: Codeunit "Employee Exit Management";
        Employee: Record Employee;
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        FinalDuesCalculation: Record "Final Dues Calculation";
        SendApprovalRequestVisible: Boolean;
        CancelApprovalRequestVisible: Boolean;
        ShowOnAfterApproval: Boolean;
        FileName: Text;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: Text;
        subject: Text;
        Body: Text;
        ProbationConfirmationLetter: Report "Probation Confirmation Letter";
        Text00001: Label 'Send Via Mail,Preview,Cancel';
        SelectedOption: Integer;
        AttachementFilePaths: Record "Attachement File Paths";
        PortalReports: Codeunit "Portal Reports";
        ResignationAcceptanceNotice: Report "Resignation Acceptance Notice";
        ResignationAcceptance: Report "Resignation Acceptance";
        ExitClearanceForm: Record "Exit Clearance Form";
        TotalUncleared: Decimal;
        EmployeeClearingStaff: Record "Employee Clearing Staff";

    local procedure IanControlAppearance()
    begin
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        if Rec.Status in [Rec.Status::New] then
            SendApprovalRequestVisible := true
        else
            SendApprovalRequestVisible := false;

        CancelApprovalRequestVisible := false;



        if Rec.Status in [Rec.Status::Approved] then
            ShowOnAfterApproval := true
        else
            ShowOnAfterApproval := false;


        EmployeeClearingStaff.Reset();
        EmployeeClearingStaff.SetRange("Employee No", Rec."Employee No");
        EmployeeClearingStaff.SetFilter(Status, '=%1|=%2', EmployeeClearingStaff.Status::"In Progress", EmployeeClearingStaff.Status::Pending);
        if EmployeeClearingStaff.FindFirst() then
            ShowOnAfterApproval := false;
    end;
}

