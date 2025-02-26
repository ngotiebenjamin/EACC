page 52203767 "Payroll Periods"
{
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Payroll Periods";


    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Period Name"; Rec."Period Name")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Payroll Period"; Rec."Start Date")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Created On"; Rec."Created On")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Closed By"; Rec."Closed By")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Closed On"; Rec."Closed On")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    //Editable = false;
                }
                field("ShowInESS"; Rec.ShowInESS)
                {
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Close Period")
            {
                Image = ClosePeriod;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    ClosePayrollPeriod.IanOnClosePayrollPeriod(Rec);
                end;
            }
            action("Initialize Period")
            {
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Report "Initialize Payroll Period";
                Visible = InitializeVisible;
            }
            action("Mail All Payslips")
            {
                ApplicationArea = All;
                Image = PostBatch;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Text0002: Label 'This is a system Generated Message. Please Do NOT Reply';
                    RecRef: RecordRef;
                    TempBlob: Codeunit "Temp Blob";
                    outStreamReport: OutStream;
                    inStreamReport: InStream;
                begin
                    Clear(ReceipientEmail);
                    if CONFIRM('Do you Want to look up employees to Mail Payslips?') then begin
                        Employee.Reset();
                        Employee.SETRANGE(Status, Employee."Employee Status"::Active);
                        if Employee.FindFirst() then begin
                            Window.OPEN('Creating #1## \#2##');
                            repeat

                                EmployeeFullName := '';
                                EmployeeFullName := Employee."Last Name" + ' ' + Employee."First Name" + ' ' + Employee."Middle Name";
                                if PayrollSalaryCard.GET(Employee."No.") then begin
                                    Employee1.Reset();
                                    Employee1.SETRANGE("No.", Employee."No.");
                                    if Employee1.FindFirst() then begin

                                        RecRef.GetTable(Employee1);
                                        TempBlob.CreateOutStream(outStreamReport);
                                        TempBlob.CreateInStream(inStreamReport);

                                        Window.UPDATE(1, Employee.FullName);
                                        ReceipientEmail.Add(Employee1."E-Mail");
                                        if ReceipientEmail.Count = 0 then begin
                                            UserSetup.Reset();
                                            UserSetup.SETRANGE("Employee No.", Employee1."No.");
                                            if UserSetup.FindFirst() then
                                                ReceipientEmail.Add(UserSetup."E-Mail");
                                        end;
                                        CLEAR(EmployeePayslip);
                                        EmployeePayslip.SETTABLEVIEW(Employee1);
                                        EmployeePayslip.InitPeriod(Rec."Start Date");

                                        Report.SaveAs(Report::"Employee Payslip2", Employee1."No.", ReportFormat::Pdf, outStreamReport, RecRef);

                                        Window.UPDATE(2, Filepath);
                                        SLEEP(100);

                                        SenderName := COMPANYNAME;
                                        Subject := Rec."Period Name" + ' Payslip';
                                        Body := 'Dear ' + EmployeeFullName +
                                        '<BR>Please Find attached ' + Rec."Period Name" + ' payslip';
                                        if ReceipientEmail.Count <> 0 then begin
                                            IansoftFactory.IanSendEmailWithSingleAttachement(ReceipientEmail, Subject, Body, Subject, AttachmentType::PDF, inStreamReport);
                                        end;
                                    end;
                                end;
                            until Employee.NEXT = 0;
                            Window.CLOSE;
                        end;
                    end;
                end;
            }
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to send approval request?') then
                        exit;
                    if ApprovalsMgmt.CheckPayrollApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmt.OnSendPayrollForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    Rec.TestField("Approval Opened", false);
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;
                    if ApprovalsMgmt.CheckPayrollApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmt.OnCancelPayrollApprovalRequest(Rec);
                end;
            }
            action("ReOpen Period")
            {
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to reopen the payroll?') then
                        exit;
                    UserSetup.Get(UserId);
                    UserSetup.TestField("Is Payroll Admin", true);
                    Rec.Status := Rec.Status::New;
                    Rec.Modify(true);
                    Message('Successfully Reopened');
                end;
            }
            action("Approval Status")
            {
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                begin
                    if Evaluate(EvaluatedDoc, Format(Rec."Start Date", 0, '<Closing><Day,2>/<Month,2>/<Year>')) then begin
                        ApprovalEntry.Reset();
                        ApprovalEntry.SetRange("Document No.", EvaluatedDoc);
                        if ApprovalEntry.FindFirst() then
                            PAGE.Run(PAGE::"Track Approvals", ApprovalEntry);
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if IanCheckIfPeriodExist then
            InitializeVisible := true
        else
            InitializeVisible := false;
    end;

    trigger OnAfterGetRecord()
    begin
        if IanCheckIfPeriodExist then
            InitializeVisible := true
        else
            InitializeVisible := false;
    end;

    trigger OnOpenPage()
    begin
        if IanCheckIfPeriodExist then
            InitializeVisible := true
        else
            InitializeVisible := false;
    end;

    var
        ClosePayrollPeriod: Codeunit "Close Payroll Period";
        InitializeVisible: Boolean;

        AttachmentType: Option PDF,Excel,Word;
        Filepath: Code[200];
        Employee: Record Employee;
        FileName: Code[250];
        SenderEmail: Text[250];
        SenderName: Text[250];
        ReceipientEmail: list of [Text];
        Subject: Text[250];
        Body: Text[250];
        UserSetup: Record "User Setup";
        EmployeeFullName: Text[250];

        IansoftFactory: Codeunit IanSoftFactory;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        EmployeePayslip: Report "Employee Payslip2";
        Window: Dialog;
        PayrollSalaryCard: Record "Payroll Salary Card";
        Employee1: Record Employee;
        AttachementFilePaths: Record "Attachement File Paths";
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Ext";
        EvaluatedDoc: Code[20];

    local procedure IanCheckIfPeriodExist(): Boolean
    var
        PayrollPeriods: Record "Payroll Periods";
    begin
        PayrollPeriods.Reset();
        exit(PayrollPeriods.IsEmpty);
    end;
}

