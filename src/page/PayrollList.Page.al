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

    SourceTableView = WHERE("Employee Status" = FILTER(Active | OnLeave | "Pending Final Payment"),
                            "Board Member" = CONST(false),
                            "Type of Employee" = FILTER(Contract | "Expertriate-Payable" | Arch));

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
                field("NHIF Number"; Rec."NHIF Number")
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
                begin

                    PayrollPeriods.Reset();
                    PayrollPeriods.SetRange(PayrollPeriods.Closed, false);
                    if PayrollPeriods.Find('-') then begin
                        if PayrollPeriods.Status in [PayrollPeriods.Status::Approved] then
                            Error('You cannot process an approved payroll');
                        if PayrollPeriods.Status in [PayrollPeriods.Status::"Pending Approval"] then
                            Error('Payroll is already under approval');
                        SelectedPeriod := PayrollPeriods."Start Date";
                    end else begin
                        Error('No Payroll period found');
                    end;


                    PayrollEmployerTransaction.Reset();
                    PayrollEmployerTransaction.SetRange("Payroll Period", SelectedPeriod);
                    if PayrollEmployerTransaction.FindSet then
                        PayrollEmployerTransaction.DeleteAll;

                    PayrollPeriodTrans.Reset();
                    PayrollPeriodTrans.SetRange("Payroll Period", SelectedPeriod);
                    if PayrollPeriodTrans.FindSet then
                        PayrollPeriodTrans.DeleteAll;

                    PayrollChargedGrants.Reset();
                    PayrollChargedGrants.SetRange("Payroll Period", SelectedPeriod);
                    if PayrollChargedGrants.FindSet then
                        PayrollChargedGrants.DeleteAll;

                    PayrollEmployeeP9TaxInfo.Reset();
                    PayrollEmployeeP9TaxInfo.SetRange("Payroll Period", SelectedPeriod);
                    if PayrollEmployeeP9TaxInfo.FindSet then
                        PayrollEmployeeP9TaxInfo.DeleteAll;



                    IanSoftFactory.IanCheckForApprovedOvertimes('');

                    // IF PRSalaryCard.GET("No.") THEN
                    // BEGIN
                    Employee.Reset();
                    Employee.SetRange("Board Member", false);
                    Employee.SetRange("Suspend Pay", false);
                    Employee.SetFilter("Employee Status", '%1|%2|%3', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave, Employee."Employee Status"::"Pending Final Payment");
                    Employee.SetFilter("Type of Employee", '%1|%2|%3', Employee."Type of Employee"::Contract,
                                                                    Employee."Type of Employee"::"Expertriate-Payable",
                                                                    Employee."Type of Employee"::Arch);
                    Employee.SetFilter("Employee Posting Group", '<>%1', '');
                    if Employee.Find('-') then begin

                        ProgressWindow.Open('Processing Salary #1#################################################################');
                        repeat
                            hasActiveGrant := false;
                            EmployeeContractDetails.Reset();
                            EmployeeContractDetails.SetRange("Employee No", Employee."No.");
                            EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                            if EmployeeContractDetails.FindFirst() then begin
                                EmployeeDonors.Reset();
                                EmployeeDonors.SetRange("Employee No", Employee."No.");
                                //EmployeeDonors.SETRANGE("Grant Status",EmployeeDonors."Grant Status"::Active);
                                EmployeeDonors.SetRange("Contract Line No", EmployeeContractDetails."Line No");
                                if EmployeeDonors.FindFirst() then
                                    hasActiveGrant := true
                                else
                                    hasActiveGrant := false;
                            end;

                            hasActiveGrant := true;

                            if hasActiveGrant then begin
                                EmployeeContractDetails.Reset();
                                EmployeeContractDetails.SetRange("Employee No", Employee."No.");
                                EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                                if EmployeeContractDetails.FindFirst() then begin
                                    ProgressWindow.Update(1, Employee."No." + ':' + Employee."Full Name");
                                    if PRSalaryCard.Get(Employee."No.") then begin
                                        ProcessPayroll.fnProcesspayroll(Employee."No.", EmployeeContractDetails."Contract Start Date"
                                        , PRSalaryCard."Basic Pay", PRSalaryCard."Pays PAYE", PRSalaryCard."Pays NSSF", PRSalaryCard."Pays NHIF"
                                        , SelectedPeriod, SelectedPeriod, '', '', EmployeeContractDetails."Contract End Date", true,
                                        Employee."Global Dimension 1 Code", false, false);
                                    end;
                                end;
                            end;
                        until Employee.Next = 0;
                        ProgressWindow.Close;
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
            action(Payslip)
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    Rec.Reset();
                    Rec.SetFilter("No.", Rec."No.");
                    Commit;
                    REPORT.Run(Report::"Employee Payslip", true, false, Rec);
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
                begin

                    PayrollPeriods.Reset();
                    PayrollPeriods.SetRange(PayrollPeriods.Closed, false);
                    if PayrollPeriods.Find('-') then begin
                        if PayrollPeriods.Status in [PayrollPeriods.Status::Approved] then
                            Error('You cannot process an approved payroll');
                        if PayrollPeriods.Status in [PayrollPeriods.Status::"Pending Approval"] then
                            Error('Payroll is already under approval');
                        SelectedPeriod := PayrollPeriods."Start Date";
                    end else begin
                        Error('No Payroll period found');
                    end;

                    PayrollPeriodTrans.Reset();
                    PayrollPeriodTrans.SetRange("Payroll Period", SelectedPeriod);
                    PayrollPeriodTrans.SetRange("Employee Code", Rec."No.");
                    if PayrollPeriodTrans.FindSet then
                        PayrollPeriodTrans.DeleteAll;

                    PayrollEmployeeP9TaxInfo.Reset();
                    PayrollEmployeeP9TaxInfo.SetRange("Payroll Period", SelectedPeriod);
                    PayrollEmployeeP9TaxInfo.SetRange("Employee Code", Rec."No.");
                    if PayrollEmployeeP9TaxInfo.FindSet then
                        PayrollEmployeeP9TaxInfo.DeleteAll;

                    PayrollEmployerTransaction.Reset();
                    PayrollEmployerTransaction.SetRange("Payroll Period", SelectedPeriod);
                    PayrollEmployerTransaction.SetRange("Employee Code", Rec."No.");
                    if PayrollEmployerTransaction.FindSet then
                        PayrollEmployerTransaction.DeleteAll;

                    PayrollChargedGrants.Reset();
                    PayrollChargedGrants.SetRange("Payroll Period", SelectedPeriod);
                    PayrollChargedGrants.SetRange("Emp Code", Rec."No.");
                    if PayrollChargedGrants.FindSet then
                        PayrollChargedGrants.DeleteAll;


                    EmployeeDonors.Reset();
                    EmployeeDonors.SetRange("Employee No", Rec."No.");
                    EmployeeDonors.SetRange("Grant Status", EmployeeDonors."Grant Status"::Active);
                    if EmployeeDonors.FindFirst() then
                        hasActiveGrant := true
                    else
                        hasActiveGrant := false;

                    hasActiveGrant := true;

                    if not hasActiveGrant then
                        Error('Employee has no active grant');

                    IanSoftFactory.IanCheckForApprovedOvertimes(Rec."No.");

                    if PRSalaryCard.Get(rec."No.") then begin
                        Employee.Reset();
                        Employee.SetFilter("No.", '=%1', Rec."No.");
                        if Employee.Find('-') then begin
                            ProgressWindow.Open('Processing Salary #1#################################################################');
                            repeat
                                EmployeeContractDetails.Reset();
                                EmployeeContractDetails.SetRange("Employee No", Employee."No.");
                                //EmployeeContractDetails.SETRANGE("Contract Status",EmployeeContractDetails."Contract Status"::Active);
                                if EmployeeContractDetails.FindFirst() then begin
                                    ProgressWindow.Update(1, Employee."No." + ':' + Employee."Full Name");
                                    if PRSalaryCard.Get(Employee."No.") then begin
                                        ProcessPayroll.fnProcesspayroll(Employee."No.", EmployeeContractDetails."Contract Start Date"
                                        , PRSalaryCard."Basic Pay", PRSalaryCard."Pays PAYE", PRSalaryCard."Pays NSSF", PRSalaryCard."Pays NHIF"
                                        , SelectedPeriod, SelectedPeriod, '', '', EmployeeContractDetails."Contract End Date", true,
                                        Employee."Global Dimension 1 Code", false, false);
                                    end;
                                end;
                            until Employee.Next = 0;
                            ProgressWindow.Close;
                        end;
                        Commit;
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
            action(Donors)
            {
                Image = Hierarchy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Employee Donors";
                RunPageLink = "Employee No" = FIELD("No.");
            }
            action("Contract Details")
            {
                Image = ContractPayment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Employee Contract Details";
                RunPageLink = "Employee No" = FIELD("No.");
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

