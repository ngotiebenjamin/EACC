report 52203525 "Net Pay"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Net Pay.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            PrintOnlyIfDetail = false;
            column(No_EmployeesHR; Employee."No.")
            {
            }
            column(FirstName_EmployeesHR; Employee."First Name")
            {
            }
            column(MiddleName_EmployeesHR; Employee."Middle Name")
            {
            }
            column(LastName_EmployeesHR; Employee."Last Name")
            {
            }
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyCity; CompanyInformation.City)
            {
            }
            column(CompanyPhoneNo; CompanyInformation."Phone No.")
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(CompanyFaxNo; CompanyInformation."Fax No.")
            {
            }
            column(CompanyWedAddress; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPhoneNo2; CompanyInformation."Phone No. 2")
            {
            }
            column(CompanyCounty; CompanyInformation.County)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(BankCode; "Bank/BranchCode")
            {
            }
            column(AccountNo; AccountNo)
            {
            }
            column(BranchName; BranchName)
            {
            }
            column(BankName; BankName)
            {
            }
            column(PayrollPeriod; PayrollPeriod)
            {
            }
            column(FOSAAccountNo_Employee; Employee."Passport Number")
            {
            }
            column(BankAccountNo_Employee; Employee."Bank Account No.")
            {
            }
            column(BankBranchNo_Employee; Employee."Bank Branch No.")
            {
            }
            column(BankCode_Employee; Employee."Bank Code")
            {
            }
            column(BankName_Employee; Employee."Bank Name")
            {
            }
            column(BranchName_Employee; Employee."Branch Name")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if not IncludeInactiveEmployees then
                    Employee.SetFilter("Employee Status", '=%1|=%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
                NetPay := 0;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriod);
                PayrollPeriodTransaction.SetRange("Transaction Code", 'NPAY');
                if PayrollPeriodTransaction.FindFirst() then
                    NetPay := PayrollPeriodTransaction.Amount;


                "Bank/BranchCode" := '';
                AccountNo := '';
                BankName := '';
                BranchName := '';
                EmployeeBankAccounts.Reset();
                EmployeeBankAccounts.SetRange("Employee No.", Employee."No.");
                if EmployeeBankAccounts.FindFirst() then begin
                    "Bank/BranchCode" := EmployeeBankAccounts."Bank Branch No.";
                    AccountNo := EmployeeBankAccounts."Bank Account No.";
                    BankName := EmployeeBankAccounts.Name;
                end;

                if NetPay = 0 then
                    CurrReport.Skip;
            end;

            trigger OnPreDataItem()
            begin
                if PayrollPeriod = 0D then
                    Error('Payroll Period Must Have a value');
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
            end;
        }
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
                    ApplicationArea = all;
                }
                field("Include Inactive Employees"; IncludeInactiveEmployees)
                {
                    ApplicationArea = all;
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

    var
        CompanyInformation: Record "Company Information";
        EmployeesHR: Record Employee;
        EmpName: Text;
        EmployeeBankAccounts: Record "Employee Bank Account";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        NetPay: Decimal;
        PayrollPeriod: Date;
        "Bank/BranchCode": Code[10];
        AccountNo: Code[50];
        BranchName: Text;
        BankName: Text;
        IncludeInactiveEmployees: Boolean;

        Procedure InitPeriod(var Payperiod: Date)
    begin
        PayrollPeriod := Payperiod;
    end;
}

