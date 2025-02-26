report 52203578 "Salary Advance Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Salary Advance Report.rdlc';

    dataset
    {
        dataitem("Request Header"; "Request Header")
        {
            DataItemTableView = WHERE("Request Type" = CONST("Salary Advance"));
            RequestFilterFields = "No.", "Employee No.", Status, "Created On", "Last Approval Date";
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
            column(ReportFilters; RequestHeaderFilters)
            {
            }
            column(LastApprovalDate_RequestHeader; "Request Header"."Last Approval Date")
            {
            }
            column(PurposeCode_RequestHeader; "Request Header"."Purpose Code")
            {
            }
            column(No_RequestHeader; "Request Header"."No.")
            {
            }
            column(EmployeeNo_RequestHeader; "Request Header"."Employee No.")
            {
            }
            column(EmployeeName_RequestHeader; "Request Header"."Employee Name")
            {
            }
            column(RequestFor_RequestHeader; "Request Header"."Request For")
            {
            }
            column(RequestType_RequestHeader; "Request Header"."Request Type")
            {
            }
            column(Purpose_RequestHeader; "Request Header".Purpose)
            {
            }
            column(PayingBank_RequestHeader; "Request Header"."Paying Bank")
            {
            }
            column(PayingBankName_RequestHeader; "Request Header"."Paying Bank Name")
            {
            }
            column(BankBalance_RequestHeader; "Request Header"."Bank Balance")
            {
            }
            column(EmployeeBalance_RequestHeader; "Request Header"."Employee Balance")
            {
            }
            column(ImprestAmount_RequestHeader; "Request Header"."Imprest Amount")
            {
            }
            column(PettyCashAmount_RequestHeader; "Request Header"."Petty Cash Amount")
            {
            }
            column(ClaimAmount_RequestHeader; "Request Header"."Claim Amount")
            {
            }
            column(Status_RequestHeader; "Request Header".Status)
            {
            }
            column(NoSeries_RequestHeader; "Request Header"."No. Series")
            {
            }
            column(CreatedOn_RequestHeader; "Request Header"."Created On")
            {
            }
            column(CreatedBy_RequestHeader; "Request Header"."Created By")
            {
            }
            column(PostingDate_RequestHeader; "Request Header"."Posting Date")
            {
            }
            column(Posted_RequestHeader; "Request Header".Posted)
            {
            }
            column(PostedBy_RequestHeader; "Request Header"."Posted By")
            {
            }
            column(PostedOn_RequestHeader; "Request Header"."Posted On")
            {
            }
            column(GlobalDimension1Code_RequestHeader; "Request Header"."Global Dimension 3 Code")
            {
            }
            column(GlobalDimension2Code_RequestHeader; "Request Header"."Global Dimension 2 Code")
            {
            }
            column(SurrenderAmount_RequestHeader; "Request Header"."Surrender Amount")
            {
            }
            column(ImprestNo_RequestHeader; "Request Header"."Imprest No.")
            {
            }
            column(Surrendered_RequestHeader; "Request Header".Surrendered)
            {
            }
            column(SurrenderBooked_RequestHeader; "Request Header"."Surrender Booked")
            {
            }
            column(SurrenderNo_RequestHeader; "Request Header"."Surrender No")
            {
            }
            column(ExpectedDateofSurrender_RequestHeader; "Request Header"."Expected Date of Surrender")
            {
            }
            column(PayMode_RequestHeader; "Request Header"."Pay Mode")
            {
            }
            column(ChequeNo_RequestHeader; "Request Header"."Cheque No")
            {
            }
            column(EFTNo_RequestHeader; "Request Header"."EFT No")
            {
            }
            column(CurrencyCode_RequestHeader; "Request Header"."Currency Code")
            {
            }
            column(ExchangeRate_RequestHeader; "Request Header"."Exchange Rate")
            {
            }
            column(AmountRequested_RequestHeader; "Request Header"."Amount Requested")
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

    trigger OnPreReport()
    begin
        RequestHeaderFilters := "Request Header".GetFilters();
    end;

    var
        CompanyInformation: Record "Company Information";
        RequestHeaderFilters: Text;
}

