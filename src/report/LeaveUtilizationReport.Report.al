report 52203515 "Leave Utilization Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Leave Utilization Report.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = WHERE("Type of Employee" = FILTER(Contract | Arch));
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
            column(GlobalDimension2Code_Employee; Employee."Department Name")
            {
            }
            column(AnnualLeaveBalance_Employee; Employee."Annual Leave Balance")
            {
            }
            column(LeaveDaysWorth; LeaveDaysWorth)
            {
            }
            column(AllocatedLeaveDays_Employee; Employee."Allocated Leave Days")
            {
            }
            column(TotalLeaveDaysTaken_Employee; Employee."Total Leave Days Taken")
            {
            }
            column(ReimbursedLeaveDays_Employee; Employee."Reimbursed Leave Days")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Employee.CalcFields(Employee."Annual Leave Balance");
                LeaveDaysWorth := 0;
                HumanResourcesSetup.Get;
                PayrollVitalSetup.Get;
                if PayrollSalaryCard.Get(Employee."No.") then begin
                    LeaveDaysWorth := (PayrollSalaryCard."Basic Pay" / PayrollVitalSetup."Monthly Working Days") * Employee."Annual Leave Balance";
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
}

