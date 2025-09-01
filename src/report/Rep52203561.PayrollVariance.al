report 52203561 "Payroll Variance"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Payroll Variance.rdl';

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
            column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }
            dataitem("Payroll Period Transaction"; "Payroll Period Transaction")
            {
                DataItemLink = "Transaction Code" = field("Transaction Code");
                column(Employee_Code; "Employee Code")
                {
                }
                column(Line_Amount; Amount)
                {
                }
                column(EMployeeNames; EMployeeNames)
                {
                }
                column(PrevLineAmount; PrevLineAmount)
                {
                }
                column(CurrLineAmount; CurrLineAmount)
                {
                }
                column(LineVariance; LineVariance)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    Clear(PrevLineAmount);
                    Clear(CurrLineAmount);
                    Clear(LineVariance);
                    Clear(EMployeeNames);
                    if EmployeeRec.Get("Employee Code") then
                        EMployeeNames := EmployeeRec.FullName();

                    PRPeriodTrans.Reset();
                    PRPeriodTrans.SetCurrentKey("Employee Code", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No");
                    PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", "Transaction Code");
                    PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", PeriodFilter);
                    PRPeriodTrans.SetRange("Employee Code", "Employee Code");
                    if PRPeriodTrans.Find('-') then begin
                        PRPeriodTrans.CalcSums(PRPeriodTrans.Amount);
                        CurrLineAmount := PRPeriodTrans.Amount;
                    end;

                    PrevLineAmount := 0;

                    PRPeriodTrans.Reset();
                    PRPeriodTrans.SetCurrentKey("Employee Code", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No");
                    PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", "Transaction Code");
                    PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", "Previous Period");
                    PRPeriodTrans.SetRange("Employee Code", "Employee Code");
                    if PRPeriodTrans.Find('-') then begin
                        PRPeriodTrans.CalcSums(PRPeriodTrans.Amount);
                        PrevLineAmount := PRPeriodTrans.Amount;

                        LineVariance := CurrLineAmount - PrevLineAmount;

                        if CurrLineAmount <> 0 then begin
                            // if PrevLineAmount <> 0 then
                            //     "Percentage Variance" := LineVariance / CurrLineAmount * 100;
                        end;

                        if CurrLineAmount = 0 then begin
                            // if PrevLineAmount <> 0 then
                            //     "Percentage Variance" := 100;
                        end;

                        if CurrLineAmount > 0 then begin
                            // if PrevLineAmount = 0 then
                            //     "Percentage Variance" := -100;
                        end;
                    end;

                    if CurrLineAmount = 0 then begin
                        if PrevLineAmount = 0 then
                            CurrReport.Skip;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    // SetFilter();
                end;
            }
            trigger OnAfterGetRecord()
            begin
                Variance := 0;
                Amount := 0;

                PRPeriodTrans.Reset();
                PRPeriodTrans.SetCurrentKey("Employee Code", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No");
                PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", "Transaction Code");
                PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", PeriodFilter);
                if PRPeriodTrans.Find('-') then begin
                    PRPeriodTrans.CalcSums(PRPeriodTrans.Amount);
                    Amount := PRPeriodTrans.Amount;
                end;

                PreviousAmount := 0;

                PRPeriodTrans.Reset();
                PRPeriodTrans.SetCurrentKey("Employee Code", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No");
                PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", "Transaction Code");
                PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", "Previous Period");
                if PRPeriodTrans.Find('-') then begin
                    PRPeriodTrans.CalcSums(PRPeriodTrans.Amount);
                    PreviousAmount := PRPeriodTrans.Amount;

                    Variance := Amount - PreviousAmount;

                    if Amount <> 0 then begin
                        if PreviousAmount <> 0 then
                            "Percentage Variance" := Variance / Amount * 100;
                    end;

                    if Amount = 0 then begin
                        if PreviousAmount <> 0 then
                            "Percentage Variance" := 100;
                    end;

                    if Amount > 0 then begin
                        if PreviousAmount = 0 then
                            "Percentage Variance" := -100;
                    end;
                end;

                if Amount = 0 then begin
                    if PreviousAmount = 0 then
                        CurrReport.Skip;
                end;
            end;

            trigger OnPreDataItem()
            begin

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
                    ApplicationArea = all;
                }
                field("Previous Period"; "Previous Period")
                {
                    Caption = 'Previous Period';
                    TableRelation = "Payroll Periods";
                    ApplicationArea = all;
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
        if PeriodFilter = 0D then Error('Please Specify the payroll period');
        PeriodName := Format(PeriodFilter, 0, '<Month Text>') + ' ' + Format(Date2DMY(PeriodFilter, 3));
        ;
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;

    trigger OnInitReport()
    begin
        PayrollPeriods.Reset();
        PayrollPeriods.SetCurrentKey("Start Date");
        PayrollPeriods.SetRange(Closed, false);
        if PayrollPeriods.FindFirst() then
            PeriodFilter := PayrollPeriods."Start Date";
    end;

    // procedure InitPeriod(var Payperiod: Date)
    // begin
    //     PayrollPeriod := Payperiod;
    // end;

    var
        PrevLineAmount: Decimal;
        CurrLineAmount: Decimal;
        LineVariance: Decimal;
        EmployeeRec: Record Employee;
        EMployeeNames: Text;
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PeriodName: Text;
        PayrollPeriods: Record "Payroll Periods";
        PRPeriodTrans: Record "Payroll Period Transaction";
        PeriodFilter: Date;
        Amount: Decimal;
        "Previous Period": Date;
        PreviousAmount: Decimal;
        Variance: Decimal;
        "Percentage Variance": Decimal;
        CompanyInformation: Record "Company Information";
}

