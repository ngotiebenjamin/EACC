report 52203553 "Payroll New Transactions"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Payroll New Transactions.rdlc';

    dataset
    {
        dataitem("Payroll Transaction Code"; "Payroll Transaction Code")
        {
            DataItemTableView = SORTING("Transaction Code") ORDER(Descending);
            RequestFilterFields = "Transaction Type", "Transaction Code";
            column(TransactionCode_PRTransactionCodes; "Transaction Code")
            {
            }
            column(TransactionName_PRTransactionCodes; "Transaction Name")
            {
            }
            column(TransactionType_PRTransactionCodes; "Transaction Type")
            {
            }
            column(Amount; Amount)
            {
            }
            column(PeriodFilter; PeriodFilter)
            {
            }
            column(PreviousAmount; PreviousAmount)
            {
            }
            column(PreviousPeriod; "Previous Period")
            {
            }
            column(variance; Variance)
            {
            }
            column(PercentageVariance; "Percentage Variance")
            {
            }
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyCity; CompanyInformation.City)
            {
            }
            column(CompanyPhoneNo; CompanyInformation."Phone No.")
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(CompanyFaxNo; CompanyInformation."Fax No.")
            {
            }
            column(CompanyWedAddress; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPhoneNo2; CompanyInformation."Phone No. 2")
            {
            }
            column(CompanyCounty; CompanyInformation.County)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Variance := 0;
                Amount := 0;
                IsInPreviousPeriod := false;

                PRPeriodTrans.Reset();
                PRPeriodTrans.SetCurrentKey("Employee Code", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No");
                PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", "Transaction Code");
                PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", "Previous Period");
                if PRPeriodTrans.FindFirst() then begin
                    IsInPreviousPeriod := true;
                end;


                PRPeriodTrans.Reset();
                PRPeriodTrans.SetCurrentKey("Employee Code", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No");
                PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", "Payroll Transaction Code"."Transaction Code");
                PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", PeriodFilter);
                if PRPeriodTrans.Find('-') then begin
                    PRPeriodTrans.CalcSums(PRPeriodTrans.Amount);
                    Amount := PRPeriodTrans.Amount;
                end;

                if IsInPreviousPeriod then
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
            area(content)
            {
                field(PeriodFilter; PeriodFilter)
                {
                    Caption = 'Period Filter';
                    TableRelation = "Payroll Periods";
                }
                field("Previous Period"; "Previous Period")
                {
                    Caption = 'Previous Period';
                    TableRelation = "Payroll Periods";
                }
            }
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
        if PeriodFilter = 0D then Error('Please specify period filter');
    end;

    var
        PRPeriodTrans: Record "Payroll Period Transaction";
        PeriodFilter: Date;
        Amount: Decimal;
        "Previous Period": Date;
        PreviousAmount: Decimal;
        Variance: Decimal;
        "Percentage Variance": Decimal;
        CompanyInformation: Record "Company Information";
        IsInPreviousPeriod: Boolean;
}

