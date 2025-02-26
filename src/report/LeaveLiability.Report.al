report 52203512 "Leave Liability"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Leave Liability.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Global Dimension 1 Code", "Global Dimension 2 Code", "Global Dimension 3 Code", "Global Dimension 4 Code", "Global Dimension 5 Code";
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
            {
            }
            column(AnnualLeaveBalance_Employee; Employee."Annual Leave Balance")
            {
            }
            column(LeaveDaysWorth; LeaveDaysWorth)
            {
            }
            column(EarnedLeaveDays_Employee; Employee."Earned Leave Days")
            {
            }
            column(DepartmentName_Employee; Employee."Department Name")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Employee.CalcFields("Annual Leave Balance", "Earned Leave Days");
                LeaveDaysWorth := 0;
                HumanResourcesSetup.Get;
                PayrollVitalSetup.Get;
                if PayrollSalaryCard.Get(Employee."No.") then begin
                    LeaveDaysWorth := Round((PayrollSalaryCard."Basic Pay" / PayrollVitalSetup."Monthly Working Days") * (Employee."Annual Leave Balance" - Employee."Earned Leave Days"));
                end;
                if LeaveDaysWorth = 0 then
                    CurrReport.Skip;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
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
        LeaveDaysToAccrueMatrix: Record "Leave Days To Accrue Matrix";
        LeaveDaysWorth: Decimal;
        PayrollSalaryCard: Record "Payroll Salary Card";
        HumanResourcesSetup: Record "Human Resources Setup";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        Basicpay: Decimal;
}

