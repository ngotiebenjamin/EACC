report 52203615 EarningsDeductions
{
    Caption = 'EarningsDeductions';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/EarningsDeductions.rdl';
    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Type of Employee";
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
            column(No; "No.")
            {
            }
            column(FullName; FullName)
            {
            }
            column(Grade; Grade)
            {

            }
            column(Step; Pointer)
            {
            }
            column(KRA_Number; "KRA Number")
            {
            }

            column(PeriodName; PeriodName)
            {
            }
            column(Designation; Designation)
            {
            }
            column(Date_of_Increment; "Date of Increment")
            {
            }
            column(Employment_Date; "Employment Date")
            {
            }
            column(NHIF_No_; "SHIF Number")
            {
            }
            column(NSSF_Number; "NSSF Number")
            {
            }
            column(Social_Security_No_; "Social Security No.")
            {
            }
            column(National_ID; "National ID")
            {
            }
            column(Birth_Date; "Birth Date")
            {
            }
            column(Pay_Period_Filter; "Pay Period Filter")
            {
            }
            column(Ethnic_Origin; "Ethnic Origin")
            {
            }
            column(SNo; SNo)
            {
            }
            column(TotalDeductions; TotalDeductions)
            {
            }
            column(Net_Pay; "Net Pay")
            {
            }

            dataitem(Earnings; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = field("No."), "Payroll Period" = field("Pay Period Filter");
                DataItemTableView = sorting("Payroll Period", "Group Order", "Sub Group Order") where("Transaction Type" = const(Income));
                DataItemLinkReference = Employee;
                column(Earning_Transaction_Code; "Transaction Code")
                {
                }
                column(Earnin_TransactionName; "Transaction Name")
                {
                }
                column(Earning_Amount; "Amount")
                {
                }
                trigger OnAfterGetRecord()
                begin
                    if (Earnings."Transaction Code" <> 'BPAY') THEN
                        if not PayrollTransaction.Get(Earnings."Transaction Code") then
                            CurrReport.Skip();
                end;
            }
            dataitem(Deductions; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = field("No."), "Payroll Period" = field("Pay Period Filter");
                DataItemTableView = sorting("Payroll Period", "Group Order", "Sub Group Order") where("Transaction Type" = const(Deduction));
                DataItemLinkReference = Employee;
                column(Deduction_Transaction_Code; "Transaction Code")
                {
                }
                column(Deduction_TransactionName; Deduction_TransactionName)
                {
                }
                column(Deduction_Amount; Deduction_Amount)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    if not PayrollTransaction.Get("Transaction Code") then
                        CurrReport.Skip();
                    Clear(Deduction_TransactionName);
                    Deduction_Amount := 0;
                    if "Transaction Code" = 'SS082' then
                        CurrReport.Skip();

                    Deduction_Amount := Amount;
                    Deduction_TransactionName := "Transaction Name";
                    if "Transaction Code" = 'SS142' then begin
                        Deduction_TransactionName := 'NSSF';
                        PayrollperiodTrasactions.Reset();
                        PayrollperiodTrasactions.SetRange("Transaction Code", 'SS082');
                        PayrollperiodTrasactions.SetRange("Payroll Period", PayrollPeriod);
                        PayrollperiodTrasactions.SetRange("Employee Code", Employee."No.");
                        if PayrollperiodTrasactions.FindFirst() then begin
                            Deduction_Amount := PayrollperiodTrasactions.Amount + Deduction_Amount;
                        end;
                    end;
                end;
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("Basic Pay", "Net Pay");
                if "Net Pay" <= 0 then
                    CurrReport.Skip();
                SNo += 1;
                if PayrollPeriodTransactionB.Get("No.", 'TOT-DED', Date2DMY(PayrollPeriod, 2), Date2DMY(PayrollPeriod, 3), '', '') then begin
                    TotalDeductions := PayrollPeriodTransactionB.Amount;
                end else begin
                    TotalDeductions := 0;
                end;

            end;

            trigger OnPreDataItem()
            begin
                SetRange("Pay Period Filter", PayrollPeriod);
                //  Setfilter("Type of Employee",'=%1|=%2', Employee."Type of Employee"::Permanent, Employee."Type of Employee"::Contract);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                field(PayrollPeriod; PayrollPeriod)
                {
                    TableRelation = "Payroll Periods"."Start Date";
                    ApplicationArea = All;
                    Caption = 'Payroll Period';
                    ToolTip = 'Specifies the payroll period for which the report is generated.';
                }
            }
        }

    }
    trigger OnPreReport()
    begin
        if PayrollPeriod = 0D then Error('Please Specify the payroll period');
        PeriodName := Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3));
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;

    trigger OnInitReport()
    var
        PayrollPeriods: Record "Payroll Periods";
    begin
        PayrollPeriods.Reset();
        PayrollPeriods.SetCurrentKey("Start Date");
        PayrollPeriods.SetRange(Closed, false);
        if PayrollPeriods.FindFirst() then
            PayrollPeriod := PayrollPeriods."Start Date";
    end;

    var
        Deduction_TransactionName: Text;
        PayrollperiodTrasactions: Record "Payroll Period Transaction";
        Deduction_Amount: Decimal;
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollPeriodTransactionB: Record "Payroll Period Transaction";
        PayrollTransaction: Record "Payroll Transaction Code";
        PeriodName: Text;
        PayrollPeriod: Date;
        TotalDeductions: Decimal;
        SNo: Integer;


    procedure InitPeriod(var Payperiod: Date)
    begin
        PayrollPeriod := Payperiod;
    end;
}
