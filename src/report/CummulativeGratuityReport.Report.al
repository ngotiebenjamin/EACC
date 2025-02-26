report 52203439 "Cummulative Gratuity Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Cummulative Gratuity Report.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            PrintOnlyIfDetail = true;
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
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            column(PeriodYear; PeriodYear)
            {
            }
            dataitem("Gratuity Ledger Entries"; "Gratuity Ledger Entries")
            {
                DataItemLink = "Employee No" = FIELD("No.");
                column(EmployeeNo_GratuityLedgerEntries; "Gratuity Ledger Entries"."Employee No")
                {
                }
                column(PayrollPeriod_GratuityLedgerEntries; "Gratuity Ledger Entries"."Payroll Period")
                {
                }
                column(PayrollYear_GratuityLedgerEntries; "Gratuity Ledger Entries"."Payroll Year")
                {
                }
                column(Amount_GratuityLedgerEntries; "Gratuity Ledger Entries".Amount)
                {
                }
                column(Paid_GratuityLedgerEntries; "Gratuity Ledger Entries".Paid)
                {
                }
                column(PeriodStartDate_GratuityLedgerEntries; "Gratuity Ledger Entries"."Period Start Date")
                {
                }
                column(PeriodEndDate_GratuityLedgerEntries; "Gratuity Ledger Entries"."Period End Date")
                {
                }
                column(Dateofconfirmation_GratuityLedgerEntries; "Gratuity Ledger Entries"."Date of confirmation")
                {
                }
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

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollVitalSetup: Record "Payroll Vital Setup";
}

