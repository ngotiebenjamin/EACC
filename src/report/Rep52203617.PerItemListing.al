report 52203617 "Per Item Listing"
{
    Caption = 'Per Item Listing';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/PerItemListing.rdl';
    dataset
    {
        dataitem(PayrollPeriodTransaction; "Payroll Period Transaction")
        {
        RequestFilterFields = "Transaction Type";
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
            column(TransactionCode; "Transaction Code")
            {
            }
            column(TransactionName; "Transaction Name")
            {
            }
            column(TransactionType; "Transaction Type")
            {
            }
            column(PeriodName;PeriodName)
            {
            }
            column(EmployeeCode; "Employee Code")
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
            trigger OnAfterGetRecord()
            begin
                TransactionCode := "Transaction Code";
                if Emp.Get("Employee Code") then begin
                    EmpName := Emp.FullName();
                end else
                    EmpName := '';
                IF TransactionCode <> 'BPAY' then
                if TransactionCode <> 'GPAY' then
                if TransactionCode <> 'NPAY' then
                if NOT PayrollTransactionCode.Get("Transaction Code") then
                CurrReport.Skip();
                
            end;
            trigger OnPreDataItem()
            begin
                if PayrollPeriod = 0D then
                    Error('Please Specify the payroll period');
                SetRange("Payroll Period", PayrollPeriod);
                If TransactionCode <> '' then
                    SetRange("Transaction Code", TransactionCode);
               // SetRange("Transaction Type", TransType);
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
                field(TransType;TransType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of transaction to be included in the report.';
                    Caption = 'Transaction Type';
                }
                field(TransactionCode; TransactionCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transaction code for which the report is generated.';
                    TableRelation = "Payroll Transaction Code";
                    Caption = 'Transaction Code';
                }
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
                PayrollPeriod:= PayrollPeriods."Start Date";
    end;
        var
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
         PayrollPeriod: Date;
         PeriodName: Text;
        PayrollPeriods: Record "Payroll Periods";
        TransactionCode: Code[20];
        Emp: Record Employee;
        EmpName: Text;
        TransType: Enum "Payroll Transaction Type";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        procedure InitPeriod(var Payperiod: Date)
    begin
        PayrollPeriod := Payperiod;
    end;
}
