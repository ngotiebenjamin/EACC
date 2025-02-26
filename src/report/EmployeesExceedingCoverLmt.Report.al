report 52203473 "Employees Exceeding Cover Lmt"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employees Exceeding Cover Lmt.rdlc';

    dataset
    {
        dataitem("Medical Ledger Entries"; "Medical Ledger Entries")
        {
            RequestFilterFields = "Medical Year Code";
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
            column(EmployeeNo_LeaveLedgerEntries; "Medical Ledger Entries"."Employee No.")
            {
            }
            column(EmployeeName_LeaveLedgerEntries; "Medical Ledger Entries"."Employee Name")
            {
            }
            column(Quantity_LeaveLedgerEntries; "Medical Ledger Entries".Amount)
            {
            }
            column(EnteredBy_LeaveLedgerEntries; "Medical Ledger Entries"."Entered By")
            {
            }
            column(PostingDate_LeaveLedgerEntries; "Medical Ledger Entries"."Posting Date")
            {
            }
            column(LeaveType_LeaveLedgerEntries; "Medical Ledger Entries"."Cover Type")
            {
            }
            column(LeaveEntryType_LeaveLedgerEntries; "Medical Ledger Entries"."Medical Entry Type")
            {
            }
            column(LeaveYearCode_LeaveLedgerEntries; "Medical Ledger Entries"."Medical Year Code")
            {
            }
            column(JobGroup; JobGroup)
            {
            }

            trigger OnAfterGetRecord()
            begin
                JobGroup := '';
                if Employee.Get("Medical Ledger Entries"."Employee No.") then
                    JobGroup := Employee.Grade;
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

