report 52203632 "Payees Payment Voucher"
{
    Caption = 'Payees Payment Voucher';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    ApplicationArea = all;
    RDLCLayout = './ssrs/PayeesPaymentVoucher.rdl';

    dataset
    {
        dataitem(PayrollPeriodTransaction; "Payroll Period Transaction")
        {
            RequestFilterFields = "Transaction Type", "Type of Employee";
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
            column(TransactionCode; PayrollPeriodTransaction."Transaction Code")
            {
            }
            column(TransactionName; "Transaction Name")
            {
            }
            column(TransactionType; "Transaction Type")
            {
            }
            column(PeriodName; PeriodName)
            {
            }
            column(EmployeeCode; "Employee Code")
            {
            }
            column(ParentName; ParentName)
            {
            }
            column(EmpAmount; "Emp Amount")
            {
            }
            column(EmpStatus; "Emp Status")
            {
            }
            column(Amount; Amount)
            {
            }
            column(PayrollPeriod; "Payroll Period")
            {
            }
            column(PeriodMonth; "Period Month")
            {
            }
            column(PeriodYear; "Period Year")
            {
            }
            column(EmpName; EmpName)
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(RowCount; RowCount)
            {

            }
            dataitem("Payroll Transaction Code"; "Payroll Transaction Code")
            {
                DataItemLink = "Transaction Code" = field("Transaction Code");
                column(GL_Account; "GL Account")
                {
                }
                column(Loan_Product_Type; "Loan Product Type")
                {
                }

                trigger OnAfterGetRecord()
                begin

                end;
            }
            trigger OnAfterGetRecord()
            begin
                if Emp.Get("Employee Code") then begin
                    EmpName := Emp.FullName();
                end else
                    EmpName := '';
                if TransType = TransType::Deduction then begin
                    if "Transaction Name" = 'Precalc. PAYE' then
                        CurrReport.Skip();
                    if "Transaction Name" = 'TOTAL DEDUCTION' then
                        CurrReport.Skip();
                    if "Transaction Name" = 'Taxable Pay' then
                        CurrReport.Skip();
                    if "Transaction Name" = 'Tax Charged' then
                        CurrReport.Skip();
                    // if "Transaction Name" = 'PAYE' then
                    //     CurrReport.Skip();
                end;

                // IF TransactionCode <> 'BPAY' then
                // if TransactionCode <> 'GPAY' then
                // if TransactionCode <> 'NPAY' then
                //  If TransactionCode <> '' then begin


                // if TransactionCode <> '' then begin
                //     PayrollTransactionCode2.Reset();
                //     PayrollTransactionCode2.SetRange("Transaction Code",PayrollPeriodTransaction."Transaction Code");
                //     PayrollTransactionCode2.SetRange("Parent Transaction Code", TransactionCode);
                //     IF PayrollTransactionCode2.FindFirst() then begin
                //         ParentTransaction.Get(PayrollTransactionCode2."Parent Transaction Code");
                //         ParentName := ParentTransaction."Transaction Name";
                //     end else
                //         CurrReport.Skip();
                // end else begin
                //     PayrollTransactionCode2.Reset();
                //     PayrollTransactionCode2.SetRange("Transaction Code",PayrollPeriodTransaction."Transaction Code");
                //     PayrollTransactionCode2.SetRange("Parent Transaction Code", TransactionCode);
                //     IF PayrollTransactionCode2.FindFirst() then begin
                //         ParentTransaction.Get(PayrollTransactionCode2."Parent Transaction Code");
                //         ParentName := ParentTransaction."Transaction Name";
                //     end;   
                // end;

                // end;

            end;

            trigger OnPreDataItem()
            begin

                if PayrollPeriod = 0D then
                    Error('Please Specify the payroll period');
                SetRange("Payroll Period", PayrollPeriod);
                if TransType = TransType::Deduction then begin
                    SetRange("Transaction Type", "Transaction Type"::Deduction);
                end else if TransType = TransType::Income then begin
                    SetRange("Transaction Type", "Transaction Type"::Income);
                end else if TransType = TransType::"Company Deduction" then begin
                    SetRange("Transaction Type", "Transaction Type"::"Company Deduction");
                end;
                // SetRange("Transaction Type", TransType)

                EmploymentType := PayrollPeriodTransaction.GetFilter("Type of Employee");
                NPAYPeriodTransaction.Reset();
                NPAYPeriodTransaction.SetRange("Pay Period Filter", PayrollPeriod);
                NPAYPeriodTransaction.SetFilter("Type of Employee", EmploymentType);
                if NPAYPeriodTransaction.FindFirst() then
                    repeat
                        NPAYPeriodTransaction.CalcFields("Net Pay");
                        NetPay += NPAYPeriodTransaction."Net Pay";
                    until NPAYPeriodTransaction.Next() = 0;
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payroll period for which the report is generated.';
                    TableRelation = "Payroll Periods";
                    Caption = 'Payroll Period';
                }
                field(TransType; TransType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of transaction to be included in the report.';
                    Caption = 'Transaction Type';
                }
                // field(TransactionCode; TransactionCode)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the transaction code for which the report is generated.';
                //     TableRelation = "Payroll Parent Transaction"."Transaction Code";
                //     Caption = 'Transaction Code';
                // }
            }
        }

    }
    trigger OnPreReport()
    begin
        if PayrollPeriod = 0D then Error('Please Specify the payroll period');
        PeriodName := Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3));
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
            PayrollPeriod := PayrollPeriods."Start Date";
    end;

    var
        EmploymentType: Text;
        NPAYPeriodTransaction: Record Employee;
        NetPay: Decimal;
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        ParentTransaction: Record "Payroll Parent Transaction";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PayrollPeriod: Date;
        PeriodName: Text;
        PayrollPeriods: Record "Payroll Periods";
        TransactionCode: Code[20];
        PayrollTransactionCode2: Record "Payroll Transaction Code";
        Emp: Record Employee;
        EmpName: Text;
        TransType: Enum "Payroll Transaction Type";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollTransactionCode1: Record "Payroll Transaction Code";
        ParentName: Text;
        RowCount: Integer;
        TypeOfEmployee: Option Permanent,Contract,Secondnment,Attachment,Intern,Casual,"Short Term",Board;

    procedure InitPeriod(var Payperiod: Date)
    begin
        PayrollPeriod := Payperiod;
    end;
}