report 52203616 "Bank Remmitance"
{
    Caption = 'Bank Remmitance';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/BankRemmitance.rdl';
    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Type of Employee","Bank Code";
            column(BankCodeFilter;BankCode)

            {
            }
            column(BankNameFilter;BankName)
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
            column(No; "No.")
            {
            }
            column(Staff_Name;FullName())
            {
            }
            column(NationalID; "National ID")
            {
            }
            column(BankAccountNo; "Bank Account No.")
            {
            }
            column(BankBranchNo; "Bank Branch No.")
            {
            }
            column(BankCode; "Bank Code")
            {
            }
            column(BankName; "Bank Name")
            {
            }
            column(Branch_Name;"Branch Name")
            {
            }
            column(Branch_Code;"Branch Code")
            {
            }
            column(SNo;SNo)
            {
            }
            column(NetPay; "Net Pay")
            {
            }
            column(PayPercentage;PayPercentage)
            {
            }
            column(PayrollPeriod;PayrollPeriod)
            {
            }
            column(PeriodName;PeriodName)
            {
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("Net Pay");
                if "Net Pay" <= 0 then
                    CurrReport.Skip();
                SNo += 1;
                PayPercentage :=100;
            end;
            trigger OnPreDataItem()
            begin
                
               // Setfilter("Type of Employee",'=%1|%2', Employee."Type of Employee"::Permanent, Employee."Type of Employee"::Contract);
                SetRange("Pay Period Filter", PayrollPeriod);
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
                field(BankCode;BankCode)
                {
                    Visible  = false;
                    ApplicationArea = All;
                    Caption = 'Bank Code';
                    ToolTip = 'Specifies the bank code for the report.';
                    TableRelation = "Kenya Bank Codes"."Bank Code";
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
        if BankCode <> '' then
        if KBABankCode.Get(BankCode) then begin
            BankName := KBABankCode."Bank Name";
        end else begin
            BankName := '';
        end;
        Employee."Pay Period Filter" := PayrollPeriod;
        SNo := 0;
    end;
       trigger OnInitReport()
        var
        PayrollPeriods: Record "Payroll Periods";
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
           PeriodName: Text;
        PayrollPeriod: Date;
        PayPercentage: Decimal;
        SNo: Integer;
        BankCode: Code[10];
        BankName: Text[100];
        KBABankCode: Record "Kenya Bank Codes";

        procedure InitPeriod(var Payperiod: Date)
    begin
        PayrollPeriod := Payperiod;
    end;
}
