page 52203760 "Payroll Card"
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = Employee;
    PromotedActionCategories = 'New,Process,Reports,Process';


    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = false;
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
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
                field(Disabled; Rec.Disabled)
                {
                    Applicationarea = all;
                }
                field("Describe Disability"; Rec."Describe Disability")
                {
                    Applicationarea = all;
                }
                field("Suspend Pay"; Rec."Suspend Pay")
                {
                    Applicationarea = all;
                }
                field("Employment Date"; Rec."Employment Date")
                {
                    Applicationarea = all;
                }
                field("Date of Leaving"; Rec."Date of Leaving")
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
                field("Payroll Type"; Rec."Global Dimension 6 Code")
                {
                    Applicationarea = all;
                }
                field("Employee Posting Group"; Rec."Employee Posting Group")
                {
                    Applicationarea = all;
                }
                field(Grade; Rec.Grade)
                {
                    Applicationarea = all;
                }
                field(Pointer; Rec.Pointer)
                {
                    Applicationarea = all;
                }
                field("Payroll Scale"; Rec."Payroll Scale")
                {
                    Applicationarea = all;
                }
                field("Nature Of Employment"; Rec."Nature Of Employment")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Payment Methods"; Rec."Payment Methods")
                {
                    Applicationarea = all;
                }
                field("Bank Account No."; Rec."Bank Account No.")
                {
                    Applicationarea = all;
                }
                field("Bank Branch No."; Rec."Bank Branch No.")
                {
                    Applicationarea = all;
                }
            }
            group(Control33)
            {
                ShowCaption = false;
                field("Percentage To Hold"; Rec."Percentage To Hold")
                {
                    Applicationarea = all;
                }
                field("Reason For Pay Suspension"; Rec."Reason For Pay Suspension")
                {
                    Applicationarea = all;
                }
                field("Flout 1/3 Rule"; Rec."Flout 1/3 Rule")
                {
                    Applicationarea = all;
                }
                field("Dont Pay Gratuity"; Rec."Dont Pay Gratuity")
                {
                    Applicationarea = all;
                }
            }
            part(Control18; "Employee Salary Card")
            {
                ApplicationArea = all;
                SubPageLink = "Employee Code" = FIELD("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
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
        }
    }
    var
    Employee: Record Employee;
        PRSalaryCard: Record "Payroll Salary Card";
        SelectedPeriod: Date;
        PayrollPeriodTrans: Record "Payroll Period Transaction";
        PayrollEmployeeP9TaxInfo: Record "Payroll Employee P9 Tax Info";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        PayrollPeriods: Record "Payroll Periods";
        ProgressWindow: Dialog;
        ProcessPayroll: Codeunit "Payroll Processing";
}

