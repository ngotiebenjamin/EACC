report 52203557 "Payroll Summary Custom"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    Caption = 'Payroll Summary';
     RDLCLayout = './ssrs/PayrollSummaryCustom.rdl';

    dataset
    {
        dataitem(Employee; Employee)
        {
            column(SerialNo; SerialNo)
            {
            }
            column(Approver1; Approver[1])
            {
            }
            column(ApproverTitle1; ApproverTitle[1])
            {
            }
            column(Caption1; Caption[1])
            {
            }
            column(ApprovalDateTime1; ApprovalDateTime[1])
            {
            }
            column(Approver2; Approver[2])
            {
            }
            column(ApproverTitle2; ApproverTitle[2])
            {
            }
            column(Caption2; Caption[2])
            {
            }
            column(ApprovalDateTime2; ApprovalDateTime[2])
            {
            }
            column(Approver3; Approver[3])
            {
            }
            column(ApproverTitle3; ApproverTitle[3])
            {
            }
            column(Caption3; Caption[3])
            {
            }
            column(ApprovalDateTime3; ApprovalDateTime[3])
            {
            }
            column(Approver4; Approver[4])
            {
            }
            column(ApproverTitle4; ApproverTitle[4])
            {
            }
            column(Caption4; Caption[4])
            {
            }
            column(ApprovalDateTime4; ApprovalDateTime[4])
            {
            }
            column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(CompanyMotto; CompanyInfo.Motto)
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
            column(FullName; FullName())
            {
            }
            column(No; "No.")
            {
            }
            column(JobTitle; "Job Title")
            {
            }
            column(Title; Title)
            {
            }
            column(PayPeriod; PayPeriod)
            {
            }
            column(BasicSalary; BasicSalary)
            {

            }
            column(GrossPay; GrossPay)
            {

            }
            column(TaxRelief; TaxRelief)
            {

            }
            column(TaxablePay; TaxablePay)
            {

            }
            column(PAYE; PAYE)
            {

            }
            column(NSSF; NSSF)
            {

            }

            COLUMN(SHIF; SHIF)
            {

            }
            column(TrainingLevy; TrainingLevy)
            {

            }
            column(Helb; Helb)
            {

            }
            column(Loan; Loan)
            {

            }
            column(Welfare; Welfare)
            {

            }
            column(Housinglevy; Housinglevy)
            {

            }
            column(TotalDeductions; TotalDeductions)
            {

            }
            column(NetPay; NetPay)
            {

            }
            column(OtherDeductions; OtherDeductions)
            {

            }
            column(OtherEarnings; OtherEarnings)
            {

            }


            trigger OnAfterGetRecord()
            begin
                BasicSalary := 0;
                GrossPay := 0;
                TaxRelief := 0;
                TaxablePay := 0;
                PAYE := 0;
                NSSF := 0;
                SHIF := 0;
                TrainingLevy := 0;
                Helb := 0;
                Loan := 0;
                Welfare := 0;
                Housinglevy := 0;
                TotalDeductions := 0;
                NetPay := 0;
                OtherDeductions := 0;
                OtherEarnings := 0;

                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetRange("Transaction Code", 'BPAY');
                if PayrollPeriodTransaction.FindFirst() then
                    BasicSalary := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetRange("Transaction Code", 'GPAY');
                if PayrollPeriodTransaction.FindFirst() then
                    GrossPay := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.Setfilter("Transaction Code", '%1|%2|%3|%4', 'PNSR', 'DEFCON', 'SHIFCON', 'NHFCON');
                if PayrollPeriodTransaction.FindSet() then begin
                    repeat
                        TaxRelief += PayrollPeriodTransaction.Amount;
                    until PayrollPeriodTransaction.Next() = 0;
                end;

                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Group Text", 'ALLOWANCE');
                if PayrollPeriodTransaction.FindSet() then begin
                    repeat
                        OtherEarnings += PayrollPeriodTransaction.Amount;
                    until PayrollPeriodTransaction.Next = 0;
                end;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'PAYE');
                if PayrollPeriodTransaction.FindFirst() then
                    PAYE := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'NSSF*');
                if PayrollPeriodTransaction.FindSet() then begin
                    repeat
                        NSSF += PayrollPeriodTransaction.Amount;
                    until PayrollPeriodTransaction.Next = 0;
                end;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'SHIF');
                if PayrollPeriodTransaction.FindFirst() then
                    SHIF := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'TXBP');
                if PayrollPeriodTransaction.FindFirst() then
                    TaxablePay := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'HELB');
                if PayrollPeriodTransaction.FindFirst() then
                    HELB := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'WELFARE');
                if PayrollPeriodTransaction.FindFirst() then
                    Welfare := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'NHF');
                if PayrollPeriodTransaction.FindFirst() then
                    Housinglevy := PayrollPeriodTransaction.Amount;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Group Text", 'STATUTORIES|DEDUCTIONS');
                if PayrollPeriodTransaction.FindSet() then begin
                    repeat
                        TotalDeductions += PayrollPeriodTransaction.Amount;
                    until PayrollPeriodTransaction.Next = 0;
                end;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                PayrollPeriodTransaction.SetFilter("Transaction Code", 'NPAY');
                if PayrollPeriodTransaction.FindFirst() then
                    NetPay := PayrollPeriodTransaction.Amount;

                if NetPay = 0 then
                    CurrReport.Skip();
                SerialNo := SerialNo + 1;

                PayrollTransactionCodes.Reset();
                PayrollTransactionCodes.SetRange("coop parameters", PayrollTransactionCodes."coop parameters"::loan);
                if PayrollTransactionCodes.FindSet() then begin
                    repeat
                        PayrollPeriodTransaction.Reset();
                        PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodFilter);
                        PayrollPeriodTransaction.SetFilter("Transaction Code", PayrollTransactionCodes."Transaction Code");
                        if PayrollPeriodTransaction.FindFirst() then
                            Loan += PayrollPeriodTransaction.Amount;
                    until PayrollTransactionCodes.Next = 0;
                end;


                prEmployerDeductions.Reset();
                prEmployerDeductions.SetRange("Employee Code", Employee."No.");
                prEmployerDeductions.SetRange("Payroll Period", PeriodFilter);
                prEmployerDeductions.SetFilter("Transaction Code", 'Training Levy');
                if prEmployerDeductions.FindFirst() then
                    TrainingLevy := prEmployerDeductions.Amount;

                PayrollPeriods.Reset();
                PayrollPeriods.SetRange("Start Date", PeriodFilter);
                if PayrollPeriods.FindFirst() then
                    Factory.GetApprovers(PayrollPeriods.RecordId, Approver, ApproverTitle, Caption, ApprovalDateTime, UserSetup);

            end;

            trigger OnPreDataItem()
            begin
                SerialNo := 0;

            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                field(PeriodFilter; PeriodFilter)
                {
                    ApplicationArea = All;
                    TableRelation = "Payroll Periods"."Start Date";
                }
            }
        }

    }

    trigger OnPreReport()
    var


    begin
        UserSetupa.Get(UserId);
        if not UserSetupa."Is Payroll Admin" then
            Error(NoAccessRights);

        PayPeriod := Format(PeriodFilter, 0, '<Month Text,3> <Year4>');
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetupa.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetupa."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;

    trigger OnInitReport()
    var
        PayPeriods: Record "Payroll Periods";
    begin
        if PeriodFilter = 0D then begin
            PayPeriods.Reset();
            PayPeriods.SetCurrentKey("Start Date");
            PayPeriods.SetAscending("Start Date", false);
            PayPeriods.SetRange("Start Date", PeriodFilter);
            PayPeriods.SetRange(Closed, false);
            if PayPeriods.FindFirst() then
                PeriodFilter := PayPeriods."Start Date";
        end;
    end;

    var
        PeriodFilter: Date;
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetupa: Record "User Setup";
        NoAccessRights: Label 'You do not have access rights to run this report.';
        PayPeriod: Text;
        SerialNo: Integer;
        OtherEarnings: Decimal;
        OtherDeductions: Decimal;
        BasicSalary: Decimal;
        GrossPay: Decimal;
        TaxRelief: Decimal;
        TaxablePay: Decimal;
        PAYE: Decimal;
        NSSF: Decimal;
        SHIF: Decimal;
        TrainingLevy: Decimal;
        Helb: Decimal;
        Loan: Decimal;
        Welfare: Decimal;
        Housinglevy: Decimal;
        TotalDeductions: Decimal;
        NetPay: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        prEmployerDeductions: Record "Payroll Employer Transaction";
        PayrollTransactionCodes: Record "Payroll Transaction Code";
        PayrollPeriods: Record "Payroll Periods";
        Factory: Codeunit IanSoftFactory;

    var
        Approver: array[8] of Text[100];

    var
        ApproverTitle: array[8] of Text[100];

    var
        Caption: array[8] of Text[100];

    var
        ApprovalDateTime: array[8] of DateTime;

    var
        UserSetup: array[5] of Record "User Setup";

    procedure InitSummary(PayPeriod: Date)
    begin
        PeriodFilter := PayPeriod;
    end;
}

