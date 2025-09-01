report 52203438 "Create EFT File"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;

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

    trigger OnPostReport()
    begin

        if PayrollPeriod = 0D then
            Error('Payroll Period Must Have a Value');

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
                if Employee.Get(PayPeriodTrans."Employee Code") then
                    if Employee."Payment Methods" = 'EFT' then begin
                        RowNo := RowNo + 1;
                        CreateExcellFile.FnCreateExcelLines(Employee."No.", Employee."Full Name",
                                                            Employee."Bank Name", Employee."Bank Account No.",
                                                            Employee."Bank Code" + Employee."Bank Branch No."
                                                            , Format(PayPeriodTrans.Amount), Format(PayrollPeriod), RowNo);
                    end;
            until PayPeriodTrans.Next = 0;
        end;
        CreateExcellFile.FnOpenExcelFile('PayrollEft' + Format(PayrollPeriod, 0, '<Month Text,3> <Year4>') + ')', 'EFT');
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
        if Employee.Get(EmpCode) then
            exit(Employee."Branch Name");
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
}

