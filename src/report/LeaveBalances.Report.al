report 52203510 "Leave Balances"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Leave Balances.rdlc';

    dataset
    {
        dataitem("Leave Ledger Entries"; "Leave Ledger Entries")
        {
            RequestFilterFields = "Leave Year Code";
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
            column(EmployeeNo_LeaveLedgerEntries; "Leave Ledger Entries"."Employee No.")
            {
            }
            column(EmployeeName_LeaveLedgerEntries; "Leave Ledger Entries"."Employee Name")
            {
            }
            column(Quantity_LeaveLedgerEntries; "Leave Ledger Entries".Quantity)
            {
            }
            column(EnteredBy_LeaveLedgerEntries; "Leave Ledger Entries"."Entered By")
            {
            }
            column(PostingDate_LeaveLedgerEntries; "Leave Ledger Entries"."Posting Date")
            {
            }
            column(LeaveType_LeaveLedgerEntries; "Leave Ledger Entries"."Leave Type")
            {
            }
            column(LeaveEntryType_LeaveLedgerEntries; "Leave Ledger Entries"."Leave Entry Type")
            {
            }
            column(LeaveYearCode_LeaveLedgerEntries; "Leave Ledger Entries"."Leave Year Code")
            {
            }
            column(JobGroup; JobGroup)
            {
            }
            column(GlobalDimension2Code_LeaveLedgerEntries; "Leave Ledger Entries"."Global Dimension 2 Code")
            {
            }
            dataitem(EmployeeRec; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No.");
                column(JobDescription_Employee; EmployeeRec."Job Description")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                JobGroup := '';
                if Employee.Get("Leave Ledger Entries"."Employee No.") then
                    JobGroup := Employee.Grade;

                if not (Employee."Type of Employee" in [Employee."Type of Employee"::Contract, Employee."Type of Employee"::Arch]) then
                    CurrReport.Skip;

                if not (Employee.Status in [Employee.Status::Active]) then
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
        JobGroup: Code[50];
        Employee: Record Employee;
}

