report 52203520 "Medical Cover statement"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Medical Cover statement.rdlc';

    dataset
    {
        dataitem("Medical Ledger Entries"; "Medical Ledger Entries")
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
            column(StartDate_MedicalLedgerEntries; "Medical Ledger Entries"."Start Date")
            {
            }
            column(EndDate_MedicalLedgerEntries; "Medical Ledger Entries"."End Date")
            {
            }
            column(EntryNo_MedicalLedgerEntries; "Medical Ledger Entries"."Entry No.")
            {
            }
            column(ApplicationNo_MedicalLedgerEntries; "Medical Ledger Entries"."Application No.")
            {
            }
            column(Description_MedicalLedgerEntries; "Medical Ledger Entries".Description)
            {
            }
            column(EmployeeNo_MedicalLedgerEntries; "Medical Ledger Entries"."Employee No.")
            {
            }
            column(CoverType_MedicalLedgerEntries; "Medical Ledger Entries"."Cover Type")
            {
            }
            column(PostingDate_MedicalLedgerEntries; "Medical Ledger Entries"."Posting Date")
            {
            }
            column(EmployeeName_MedicalLedgerEntries; "Medical Ledger Entries"."Employee Name")
            {
            }
            column(Amount_MedicalLedgerEntries; "Medical Ledger Entries".Amount)
            {
            }
            column(DepartmentCode_MedicalLedgerEntries; "Medical Ledger Entries"."Department Code")
            {
            }
            column(EnteredBy_MedicalLedgerEntries; "Medical Ledger Entries"."Entered By")
            {
            }
            column(MedicalYearCode_MedicalLedgerEntries; "Medical Ledger Entries"."Medical Year Code")
            {
            }
            column(MedicalEntryType_MedicalLedgerEntries; "Medical Ledger Entries"."Medical Entry Type")
            {
            }
            column(ReceiptApprovalDate_MedicalLedgerEntries; "Medical Ledger Entries"."Receipt Approval Date")
            {
            }
            column(DocumentNo_MedicalLedgerEntries; "Medical Ledger Entries"."Document No.")
            {
            }
            column(GlobalDimension1Code_MedicalLedgerEntries; "Medical Ledger Entries"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_MedicalLedgerEntries; "Medical Ledger Entries"."Global Dimension 2 Code")
            {
            }
            column(MedicalApplicationNo_MedicalLedgerEntries; "Medical Ledger Entries"."Medical Application No.")
            {
            }
            column(JournalBatchName_MedicalLedgerEntries; "Medical Ledger Entries"."Journal Batch Name")
            {
            }
            column(Closed_MedicalLedgerEntries; "Medical Ledger Entries".Closed)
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
}

