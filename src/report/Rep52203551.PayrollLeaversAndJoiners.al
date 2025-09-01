report 52203551 "Payroll Leavers And Joiners"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Payroll Leavers And Joiners.rdlc';

    dataset
    {
        dataitem("Detailed Payroll Variance"; "Detailed Payroll Variance")
        {
            DataItemTableView = WHERE(Nature = CONST(Existence));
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
            column(GratuityAmount; GratuityAmount)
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
            column(Nature_DetailedPayrollVariance; "Detailed Payroll Variance".Nature)
            {
            }
            column(IsInPrevious_DetailedPayrollVariance; "Detailed Payroll Variance".IsInPrevious)
            {
            }
            column(IsnInCurrent_DetailedPayrollVariance; "Detailed Payroll Variance".IsnInCurrent)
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
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        IsBetweenDates: Boolean;
        Grade: Code[10];
        SelectedPeriod: Date;
        GrossPay: Decimal;
        NetPay: Decimal;
        PayrollType: Code[50];
        EmployerName: Text;
        EmployeeName: Text;
        Employee: Record Employee;
}

