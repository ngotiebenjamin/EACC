report 52203597 "Create Payroll EFT"
{
    ProcessingOnly = true;
    Caption = 'Create Payroll EFT';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Payroll Period"; PayrollPeriod)
                {
                    TableRelation = "Payroll Periods"."Start Date";
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }
    trigger OnPreReport()
    var
    UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        if not UserSetup."Is Payroll Admin" then
        Error('You are not allowed to process this report.Please  Contact Administrator!');
    end;
    trigger OnInitReport()
    begin
        INITPERIOD(PayrollPeriod);
    end;

    trigger OnPostReport()
    var
    Payperiods: Record "Payroll Periods";
    begin

        if PayrollPeriod = 0D then
            Error('Payroll Period Must Have a Value');
            Payperiods.Reset();
            Payperiods.SetRange("Start Date",PayrollPeriod);
            PayPeriods.FindFirst();
            // if Payperiods.Status <> Payperiods.Status::Approved then
            // Error('Payroll Period %1 needs to be approved to generate EFT',PayrollPeriod);
            // if Payperiods."EFT Generated" then
            // Error('EFT has already been generated for this period');
        CreateExcellFile.FnMakeExcelHeader();
        RowNo := 1;

        CompanyInformation.Get;
        CompanyInformation.TestField("Bank Branch No.");
        CompanyInformation.TestField("Bank Account No.");

        PayPeriodTrans.Reset();
        PayPeriodTrans.SetRange("Payroll Period", PayrollPeriod);
        PayPeriodTrans.SetRange("Transaction Code", 'NPAY');
        if PayPeriodTrans.FindSet then begin
            repeat
                if Employee.Get(PayPeriodTrans."Employee Code") then begin
                        RowNo := RowNo + 1;
                        CreateExcellFile.FnCreateExcelLines(Employee.FullName(),
                                                             Employee."Bank Account No.",Format(PayPeriodTrans.Amount),Employee."Bank Name",
                                                            Employee."Bank Code"+', ' + Employee."Bank Branch No."
                                                            , Format(PayrollPeriod, 0, '<Month Text> <Year4>') + ' Salaries',CompanyInformation."Bank Account No.",RowNo);
                    end;
            until PayPeriodTrans.Next = 0;
        end;
       CreateExcellFile.FnCreateBookExcelFile('Payroll Eft' + Format(PayrollPeriod, 0, '<Month Text> <Year4>') + ')', 'EFT');
       //  Payperiods."EFT Generated" := true;
         Payperiods.Modify();
    end;

    var
        PayPeriodTrans: Record "Payroll Period Transaction";
        PayrollPeriod: Date;
        CreateExcellFile: Codeunit "Create NetPay File";
        RowNo: Integer;
        TotalAmount: Decimal;
        Employee: Record Employee;
        CompanyInformation: Record "Company Information";

    local procedure IanGetEmpName(EmpCode: Code[20]): Text
    var
        EmployeesHR: Record Employee;
    begin
        if EmployeesHR.Get(EmpCode) then
            exit(EmployeesHR."First Name" + ' ' + EmployeesHR."Middle Name" + ' ' + EmployeesHR."Last Name");
    end;

    local procedure IanGetBankName(EmpCode: Code[20]): Text
    var
        EmployeeBankAccounts: Record "Employee Bank Accounts";
    begin
        if Employee.Get(EmpCode) then
            exit(Employee."Bank Name");
    end;

    local procedure IanGetBranchName(EmpCode: Code[20]): Text
    var
        EmployeeBankAccounts: Record "Employee Bank Accounts";
    begin
        if Employee.Get(EmpCode) then begin
            EmployeeBankAccounts.Reset();
            EmployeeBankAccounts.SetRange("Employee Code",EmpCode);
            EmployeeBankAccounts.SetRange("Branch Code",Employee."Bank Branch No.");
            EmployeeBankAccounts.FindFirst();
            exit(EmployeeBankAccounts."Branch Name");
        end;
    end;

    local procedure IanGetBranchCode(EmpCode: Code[20]): Text
    var
        EmployeeBankAccounts: Record "Employee Bank Accounts";
    begin
        if Employee.Get(EmpCode) then
            exit(Employee."Bank Code" + Employee."Bank Branch No.");
    end;

    local procedure IanGetAccNo(EmpCode: Code[20]): Text
    var
        EmployeeBankAccounts: Record "Employee Bank Accounts";
    begin
        if Employee.Get(EmpCode) then
            exit(Employee."Bank Account No.");
    end;

    procedure InitPeriod(Period:Date)
    begin
        PayrollPeriod := Period;
    end;
}

