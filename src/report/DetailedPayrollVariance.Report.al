report 52203443 "Detailed Payroll Variance"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Detailed Payroll Variance.rdlc';

    dataset
    {
        dataitem("Detailed Payroll Variance"; "Detailed Payroll Variance")
        {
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
            column(EntryNo_DetailedPayrollVariance; "Detailed Payroll Variance"."Entry No")
            {
            }
            column(TransactionCode_DetailedPayrollVariance; "Detailed Payroll Variance"."Transaction Code")
            {
            }
            column(TransactionName_DetailedPayrollVariance; "Detailed Payroll Variance"."Transaction Name")
            {
            }
            column(EmployeeNo_DetailedPayrollVariance; "Detailed Payroll Variance"."Employee No.")
            {
            }
            column(EmployeeName_DetailedPayrollVariance; "Detailed Payroll Variance"."Employee Name")
            {
            }
            column(CurrentPeriod_DetailedPayrollVariance; "Detailed Payroll Variance"."Current Period")
            {
            }
            column(PreviousPeriod_DetailedPayrollVariance; "Detailed Payroll Variance"."Previous Period")
            {
            }
            column(PreviousAmount_DetailedPayrollVariance; "Detailed Payroll Variance"."Previous Amount")
            {
            }
            column(CurrentAmount_DetailedPayrollVariance; "Detailed Payroll Variance"."Current Amount")
            {
            }
            column(Variance_DetailedPayrollVariance; "Detailed Payroll Variance".Variance)
            {
            }
            column(Percentage_DetailedPayrollVariance; "Detailed Payroll Variance".Percentage)
            {
            }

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
            area(content)
            {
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
    begin
        //CalculateVariance.IanCalculateVariance(PreviousPeriod,CurrentPeriod);
    end;

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PreviousAmount: Decimal;
        CurrentAmount: Decimal;
        PreviousPeriod: Date;
        CalculateVariance: Codeunit "Calculate Variance";
        CurrentPeriod: Date;
}

