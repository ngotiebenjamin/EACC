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
    SourceTableView = Sorting("Start Date") order(descending);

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
                // Visible =false;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    ClosePayrollPeriod.IanOnClosePayrollPeriod(Rec);
                end;
            }
            action("Test Base64")
            {
                ApplicationArea = all;
                Visible = false;
                trigger OnAction()
                var
                    PayrollPeriods: Codeunit "Portal Reports";
                    MyBlob: Text;
                begin
                    // MyBlob := PayrollPeriods.GetPerItemListingReport(8, 2025);
                    // Message(MyBlob);
                    Rec.Status := Rec.Status::New;
                    Rec.Modify();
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
                    PayrollProcesing: Codeunit "Payroll Processing";
                begin

                    PayrollProcesing.EmailPayslips(Rec);
                end;
            }
            action("View Details")
            {
                ApplicationArea = All;
                Image = View;
                Promoted = true;
                PromotedCategory = Category7;
                trigger OnAction()
                var
                    PayrollHeader: Record "Payroll Periods";
                begin
                    PayrollHeader.Reset();
                    PayrollHeader.SetRange("Start Date", Rec."Start Date");
                    Page.Run(Page::"Payroll Approval Card", PayrollHeader);
                end;
            }

            action("Payroll Summary")
            {
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;

                trigger OnAction()
                var
                    PayrollSummary: Report "Payroll Summary Custom";
                begin
                    PayrollSummary.InitSummary(Rec."Start Date");
                    PayrollSummary.Run();
                end;
            }
            action(EarningsDeductionsSummary)
            {
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                RunObject = Report EarningsDeductionsSummary;
            }
            action("Payroll Variance")
            {
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                RunObject = Report "Payroll Variance";
            }
            action("Payroll Detailed Variance")
            {
                ApplicationArea = All;
                Image = Report;

                Promoted = true;
                PromotedCategory = Report;
                RunObject = Report "Detailed Payroll Variance";
            }
            action("Gratuity Contribution")
            {
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                RunObject = Report "Gratuity Contribution";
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

