report 52203424 "Annual Leave Balances"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Annual Leave Balances.rdlc';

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
            column(EmployeeName; EmployeeName)
            {
            }
            column(JobGroup; JobGroup)
            {
            }
            column(JobTitle; JobTitle)
            {
            }
            column(GlobalDimension2Code_LeaveLedgerEntries; "Leave Ledger Entries"."Global Dimension 2 Code")
            {
            }

            trigger OnAfterGetRecord()
            begin
                JobGroup := '';
                JobGroup := '';
                EmployeeName := '';
                if Employee.Get("Leave Ledger Entries"."Employee No.") then begin
                    JobGroup := Employee.Grade;
                    JobTitle := Employee."Job Description";
                    EmployeeName := Employee."Full Name";
                end;


                if not (Employee."Type of Employee" in [Employee."Type of Employee"::Contract, Employee."Type of Employee"::Arch]) then
                    CurrReport.Skip;

                if not (Employee.Status in [Employee.Status::Active]) then
                    CurrReport.Skip;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                LeaveTypes.Reset();
                LeaveTypes.SetRange("Is Annual Leave", true);
                if LeaveTypes.FindFirst() then
                    "Leave Ledger Entries".SetRange("Leave Ledger Entries"."Leave Type", LeaveTypes.Code)
                else
                    Error('No Leave type marked as %1', LeaveTypes."Is Annual Leave");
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
        LeaveTypes: Record "Leave Types";
        EmployeeName: Text;
        JobGroup: Text;
        JobTitle: Text;
        Employee: Record Employee;
}

