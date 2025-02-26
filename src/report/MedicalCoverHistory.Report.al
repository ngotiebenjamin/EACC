report 52203519 "Medical Cover History"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Medical Cover History.rdlc';

    dataset
    {
        dataitem("Medical Cover Receipt"; "Medical Cover Receipt")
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
            column(FullName_Employee; "Medical Cover Receipt"."Employee Name")
            {
            }
            column(No_Employee; "Medical Cover Receipt"."Employee No")
            {
            }
            column(ApplicationNo_MedicalCoverReceipt; "Medical Cover Receipt"."Application No")
            {
            }
            column(MedicalStatus_MedicalCoverReceipt; "Medical Cover Receipt"."Medical Status")
            {
            }
            column(Comments_MedicalCoverReceipt; "Medical Cover Receipt".Comments)
            {
            }
            column(Noseries_MedicalCoverReceipt; "Medical Cover Receipt"."No. series")
            {
            }
            column(EmployeeName_MedicalCoverReceipt; "Medical Cover Receipt"."Employee Name")
            {
            }
            column(GlobalDimension1Code_MedicalCoverReceipt; "Medical Cover Receipt"."Global Dimension 1 Code")
            {
            }
            column(HospitalName_MedicalCoverReceipt; "Medical Cover Receipt"."Hospital Name")
            {
            }
            column(DoctorsName_MedicalCoverReceipt; "Medical Cover Receipt"."Doctor's Name")
            {
            }
            column(Attachment_MedicalCoverReceipt; "Medical Cover Receipt".Attachment)
            {
            }
            column(SupervisorCode_MedicalCoverReceipt; "Medical Cover Receipt"."Supervisor Code")
            {
            }
            column(SupervisorName_MedicalCoverReceipt; "Medical Cover Receipt"."Supervisor Name")
            {
            }
            column(ReceiptAmount_MedicalCoverReceipt; "Medical Cover Receipt"."Receipt Amount")
            {
            }
            column(DateFilter_MedicalCoverReceipt; "Medical Cover Receipt"."Date Filter")
            {
            }
            column(Status_MedicalCoverReceipt; "Medical Cover Receipt".Status)
            {
            }
            column(CoverType_MedicalCoverReceipt; "Medical Cover Receipt"."Cover Type")
            {
            }
            column(StartDate_MedicalCoverReceipt; "Medical Cover Receipt"."Start Date")
            {
            }
            column(EndDate_MedicalCoverReceipt; "Medical Cover Receipt"."End Date")
            {
            }
            column(ApplicationDate_MedicalCoverReceipt; "Medical Cover Receipt"."Application Date")
            {
            }
            column(UserID_MedicalCoverReceipt; "Medical Cover Receipt"."User ID")
            {
            }
            column(LimitAmount_MedicalCoverReceipt; "Medical Cover Receipt"."Limit Amount")
            {
            }
            column(UsedAmount_MedicalCoverReceipt; "Medical Cover Receipt"."Used Amount")
            {
            }
            column(BalanceBefore_MedicalCoverReceipt; "Medical Cover Receipt"."Balance Before")
            {
            }
            column(BalanceAfter_MedicalCoverReceipt; "Medical Cover Receipt"."Balance After")
            {
            }
            column(ReturnDate_MedicalCoverReceipt; "Medical Cover Receipt"."Return Date")
            {
            }
            column(ReportingDate_MedicalCoverReceipt; "Medical Cover Receipt"."Reporting Date")
            {
            }
            column(CreatedBy_MedicalCoverReceipt; "Medical Cover Receipt"."Created By")
            {
            }
            column(CreatedOn_MedicalCoverReceipt; "Medical Cover Receipt"."Created On")
            {
            }
            column(ContactAddress_MedicalCoverReceipt; "Medical Cover Receipt"."Contact Address")
            {
            }
            column(EmployeePhoneNo_MedicalCoverReceipt; "Medical Cover Receipt"."Employee Phone No.")
            {
            }
            column(MedicalCalenderCode_MedicalCoverReceipt; "Medical Cover Receipt"."Medical Calender Code")
            {
            }
            column(Posted_MedicalCoverReceipt; "Medical Cover Receipt".Posted)
            {
            }
            column(ApprovalEntries_MedicalCoverReceipt; "Medical Cover Receipt"."Approval Entries")
            {
            }
            column(GlobalDimension2Code_MedicalCoverReceipt; "Medical Cover Receipt"."Global Dimension 2 Code")
            {
            }
            column(PhoneNo_MedicalCoverReceipt; "Medical Cover Receipt"."Phone No.")
            {
            }
            column(EMailAddress_MedicalCoverReceipt; "Medical Cover Receipt"."E-Mail Address")
            {
            }
            column(PostingDate_MedicalCoverReceipt; "Medical Cover Receipt"."Posting Date")
            {
            }
            column(ReceiptNo_MedicalCoverReceipt; "Medical Cover Receipt"."Receipt No")
            {
            }
            column(ExceedBalance_MedicalCoverReceipt; "Medical Cover Receipt"."Exceed Balance")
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
}

