report 52203514 "Leave Statement"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Leave Statement.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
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
            column(GratuityAmount; GratuityAmount)
            {
            }
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            dataitem("Leave Ledger Entries"; "Leave Ledger Entries")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                DataItemTableView = WHERE("Leave Type" = FILTER(<> 'SCK'));
                RequestFilterFields = "Leave Year Code";
                column(ApplicationNo_LeaveLedgerEntries; "Leave Ledger Entries"."Application No.")
                {
                }
                column(Description_LeaveLedgerEntries; "Leave Ledger Entries".Description)
                {
                }
                column(EmployeeNo_LeaveLedgerEntries; "Leave Ledger Entries"."Employee No.")
                {
                }
                column(LeaveType_LeaveLedgerEntries; "Leave Ledger Entries"."Leave Type")
                {
                }
                column(PostingDate_LeaveLedgerEntries; "Leave Ledger Entries"."Posting Date")
                {
                }
                column(Quantity_LeaveLedgerEntries; "Leave Ledger Entries".Quantity)
                {
                }
                column(LeaveYearCode_LeaveLedgerEntries; "Leave Ledger Entries"."Leave Year Code")
                {
                }
                column(LeaveEntryType_LeaveLedgerEntries; "Leave Ledger Entries"."Leave Entry Type")
                {
                }
                column(DocumentNo_LeaveLedgerEntries; "Leave Ledger Entries"."Document No.")
                {
                }
                column(LeaveApplicationNo_LeaveLedgerEntries; "Leave Ledger Entries"."Leave Application No.")
                {
                }
                column(StartDate_LeaveLedgerEntries; "Leave Ledger Entries"."Start Date")
                {
                }
                column(EndDate_LeaveLedgerEntries; "Leave Ledger Entries"."End Date")
                {
                }
                column(Closed_LeaveLedgerEntries; "Leave Ledger Entries".Closed)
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
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
}

