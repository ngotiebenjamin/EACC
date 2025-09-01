page 52203765 "Payroll List"
{
    CardPageID = "Payroll Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Employee;
    PromotedActionCategories = 'New,Process,Reports,Process,Batch';
    SourceTableView = WHERE("Employee Status" = FILTER(Active | OnLeave | "Pending Final Payment"),
                            "Board Member" = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Basic Salary"; Rec."Basic Salary")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("Employee Posting Group"; Rec."Employee Posting Group")
                {
                    Applicationarea = all;
                }
                field("National ID"; Rec."National ID")
                {
                    Applicationarea = all;
                }
                field("SHIF Number"; Rec."SHIF Number")
                {
                    Applicationarea = all;
                }
                field("NSSF Number"; Rec."NSSF Number")
                {
                    Applicationarea = all;
                }
                field("KRA Number"; Rec."KRA Number")
                {
                    Applicationarea = all;
                }
                field("Payroll Scale"; Rec."Payroll Scale")
                {
                    Applicationarea = all;
                }
                field("Employment Date"; Rec."Employment Date")
                {
                    Applicationarea = all;
                }
                field(Disabled; Rec.Disabled)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Payroll Process")
            {
                Caption = 'Process Payroll';
                Image = PayrollStatistics;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Text000: Label '@1@@@@@@@@@@@@@@@@@@@@@';
                    IsSecondary: Boolean;
                    LessThanAThird: Boolean;
                    AthirdCount: Integer;
                    Emp: Record Employee;
                begin
AthirdCount := 0;
          PayrollPeriods.Reset;
                    PayrollPeriods.SetRange(PayrollPeriods.Closed, false);
                    if PayrollPeriods.Find('-') then begin
                        SelectedPeriod := PayrollPeriods."Start Date";
                    end else begin
                        Error('No Payroll period found');
                    end;



                    PayrollEmployerTransaction.Reset;
                    PayrollEmployerTransaction.SetRange("Payroll Period", SelectedPeriod);
                    if PayrollEmployerTransaction.FindSet then
                        PayrollEmployerTransaction.DeleteAll;

                    PayrollPeriodTrans.Reset;
                    PayrollPeriodTrans.SetRange("Payroll Period", SelectedPeriod);
                    if PayrollPeriodTrans.FindSet then
                        PayrollPeriodTrans.DeleteAll;

                    PayrollEmployeeP9TaxInfo.Reset;
                    PayrollEmployeeP9TaxInfo.SetRange("Payroll Period", SelectedPeriod);
                    if PayrollEmployeeP9TaxInfo.FindSet then
                        PayrollEmployeeP9TaxInfo.DeleteAll;

                   // if PRSalaryCard.Get(Rec."No.") then begin
                        Employee.Reset;
                        Employee.SetFilter("Employee Status", '=%1|=%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
                        Employee.SetFilter("Type of Employee", '<>%1|<>%2', Employee."Type of Employee"::"Short Term",Employee."Type of Employee"::Casual);
                        Employee.SetFilter("Nature Of Employment",'<>%1', Employee."Nature Of Employment"::Board);
                        if Employee.Find('-') then begin
                            ProgressWindow.Open('Processing Salary #1#################################################################');
                            repeat
                                ProgressWindow.Update(1, Employee."No." + ':' + Employee."Full Name");
                                if Employee."Type of Employee" in [Employee."Type of Employee"::seconded] then
                                    IsSecondary := true
                                else
                                    IsSecondary := false;
                                if PRSalaryCard.Get(Employee."No.") then begin
                                    ProcessPayroll.fnProcesspayroll(Employee."No.", Employee."Employment Date"
                                    , PRSalaryCard."Basic Pay", PRSalaryCard."Pays PAYE", PRSalaryCard."Pays NSSF", PRSalaryCard."Pays SHIF"
                                    , SelectedPeriod, SelectedPeriod, '', '', Employee."Termination Date", true,
                                    Employee."Global Dimension 1 Code", PRSalaryCard."Insurance Certificate?", IsSecondary,LessThanAThird);
                                    if LessThanAThird then
                                        AthirdCount += 1;
                                end;
                            until Employee.Next = 0;
                            ProgressWindow.Close;
                        end;
                        Commit;
                    //end;
                    if AthirdCount > 0 then begin
                        Emp.Reset();
                        Emp.SetRange("Pay Period Filter", SelectedPeriod);
                        Emp.SetRange("Employee Status", Employee."Employee Status"::Active);
                        Report.Run(Report::"Less than a third", true, false, Emp);
                    end;
                    Commit;
                    //END;
                end;
            }
            action("Earnings & Deductions")
            {
                Image = ShowMatrix;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Employee Earning & Deductions";
                RunPageLink = "Employee Code" = FIELD("No.");
            }
            action("New Payslip")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Payslip';

                trigger OnAction()
                var
                    Emp: Record Employee;
                begin
                    Emp.Reset();
                    Emp.SetFilter("No.", Rec."No.");
                    REPORT.Run(Report::"New Payslip", true, false, Emp);
                end;
            }
            action(Payslip)
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                Emp: Record Employee;
                begin
                    Emp.Reset();
                    Emp.SetFilter("No.", Rec."No.");
                    REPORT.Run(Report::Payslip, true, false, Emp);
                end;
            }
           
             action(Payslip2)
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption ='Payroll Payslip';
                Visible = false;

                trigger OnAction()
                var
                Emp: Record "Payroll Salary Card";
                begin
                    Emp.Reset();
                    Emp.SetFilter("Employee Code", Rec."No.");
                    REPORT.Run(Report::TablePayslip, true, false, Emp);
                end;
            }

            action("Process Current")
            {
                Caption = 'Process Current';
                Image = PayrollStatistics;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Text000: Label '@1@@@@@@@@@@@@@@@@@@@@@';
                    IsSecondary: Boolean;
                    LessThanAThird: Boolean;
                    Emp: Record Employee;
                begin
                    
                    PayrollPeriods.Reset;
                    PayrollPeriods.SetRange(PayrollPeriods.Closed, false);
                    if PayrollPeriods.Find('-') then begin
                        SelectedPeriod := PayrollPeriods."Start Date";
                    end else begin
                        Error('No Payroll period found');
                    end;
                    if Rec."Nature Of Employment" = Rec."Nature Of Employment"::Board then
                        Error('Board Members cannot be processed using this payroll');
                    if Rec."Type of Employee" = Rec."Type of Employee"::"Short Term" then
                        Error('Short Term Employees cannot be processed using this payroll');
                    if Rec."Type of Employee" = Rec."Type of Employee"::Casual then
                        Error('Casual Employees cannot be processed using this payroll');

                    PayrollPeriodTrans.Reset;
                    PayrollPeriodTrans.SetRange("Payroll Period", SelectedPeriod);
                    PayrollPeriodTrans.SetRange("Employee Code", Rec."No.");
                    if PayrollPeriodTrans.FindSet then
                        PayrollPeriodTrans.DeleteAll;

                    PayrollEmployeeP9TaxInfo.Reset;
                    PayrollEmployeeP9TaxInfo.SetRange("Payroll Period", SelectedPeriod);
                    PayrollEmployeeP9TaxInfo.SetRange("Employee Code", Rec."No.");
                    if PayrollEmployeeP9TaxInfo.FindSet then
                        PayrollEmployeeP9TaxInfo.DeleteAll;

                    if PRSalaryCard.Get(Rec."No.") then begin
                        Employee.Reset;
                        Employee.SetFilter("No.", '=%1', Rec."No.");
                        if Employee.Find('-') then begin
                            ProgressWindow.Open('Processing Salary #1#################################################################');
                            repeat
                                ProgressWindow.Update(1, Employee."No." + ':' + Employee."Full Name");
                                if Employee."Type of Employee" in [Employee."Type of Employee"::seconded] then
                                    IsSecondary := true
                                else
                                    IsSecondary := false;
                                if PRSalaryCard.Get(Employee."No.") then begin
                                    ProcessPayroll.fnProcesspayroll(Employee."No.", Employee."Employment Date"
                                    , PRSalaryCard."Basic Pay", PRSalaryCard."Pays PAYE", PRSalaryCard."Pays NSSF", PRSalaryCard."Pays SHIF"
                                    , SelectedPeriod, SelectedPeriod, '', '', Employee."Termination Date", true,
                                    Employee."Global Dimension 1 Code", PRSalaryCard."Insurance Certificate?", IsSecondary,LessThanAThird);
                                end else begin

                                end;
                            until Employee.Next = 0;
                            ProgressWindow.Close;
                        end;
                        
                        Commit;
                        if LessThanAThird then begin
                            Emp.Reset();
                            Emp.SetRange("Pay Period Filter", SelectedPeriod);
                            Emp.SetRange("Employee Status", Employee."Employee Status"::Active);
                            Emp.SetRange("No.", Rec."No.");
                            Report.Run(Report::"Less than a third", true, false, Emp);
                        end;
                    end;                    
                end;
            }
            action("Bulk Transaction")
            {
                Image = AddToHome;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                //RunObject = XMLport "Import Bulk Payroll Codes.";
            }
           
            action("Contract Details")
            {
                Visible = false;
                Image = ContractPayment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Employee Contract Details";
                RunPageLink = "Employee No" = FIELD("No.");
            }
            action("Import Payroll Employee Transaction")
            {
                Image = Import;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    DataShare: Codeunit "Data Share";
                    PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
                    ConfirmManagement: Codeunit "Confirm Management";
                begin
                    if GuiAllowed then
                        if ConfirmManagement.GetResponseOrDefault('Are you sure to import the data in your excel sheet? Please confirm the accuracy of the data before proceeding', false) then begin
                            Datashare.ReadExcelSheet();
                            DataShare.ImportPayrollEmployeeTransaction(PayrollEmployeeTransaction);
                        end else
                            exit;
                    CurrPage.Update();

                end;
            }
            action("Export Payroll Employee Transaction")
            {
                Image = Export;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;
                Caption = 'Export Template';

                trigger OnAction()
                var
                    DataShare: Codeunit "Data Share";
                    PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
                begin
                    DataShare.ExportPayrollEmployeeTransactionTemplate();
                end;
            }
        }
    }

    var
        PayrollPeriods: Record "Payroll Periods";
        Employee: Record Employee;
        PRSalaryCard: Record "Payroll Salary Card";
        SelectedPeriod: Date;
        ProgressWindow: Dialog;
        ProcessPayroll: Codeunit "Payroll Processing";
        PayrollPeriodTrans: Record "Payroll Period Transaction";
        PayrollEmployeeP9TaxInfo: Record "Payroll Employee P9 Tax Info";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        ContractStartDate: Date;
        ContractEndDate: Date;
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollChargedGrants: Record "Payroll Charged Grants";
        EmployeeDonors: Record "Employee Donors";
        hasActiveGrant: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
}

