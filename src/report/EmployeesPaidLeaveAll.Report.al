report 52203474 "Employees Paid Leave All."
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employees Paid Leave All..rdlc';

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
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            dataitem("Leave Allowance Ledger Entries"; "Leave Allowance Ledger Entries")
            {
                DataItemLink = "Employee No" = FIELD("No.");
                column(EmployeeNo_LeaveAllowanceLedgerEntries; "Leave Allowance Ledger Entries"."Employee No")
                {
                }
                column(PayrollPeriod_LeaveAllowanceLedgerEntries; "Leave Allowance Ledger Entries"."Payroll Period")
                {
                }
                column(PayrollYear_LeaveAllowanceLedgerEntries; "Leave Allowance Ledger Entries"."Payroll Year")
                {
                }
                column(Amount_LeaveAllowanceLedgerEntries; "Leave Allowance Ledger Entries".Amount)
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
}

