report 52203629 "Attachment Payroll Report"
{
    Caption = 'Attachment Payroll Report';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './ssrs/FAttachmentPayrollReport.rdl';
    DefaultLayout = RDLC;
    dataset
    {
        dataitem(Employee; Employee)
        {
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
            column(SNo;SNo)
            {
            }
            column(No_;"No.")
            {
            }
            column(FullName;FullName)
            {
            }
            column(Department;Department)
            {
            }
            column(KRA_Number;"KRA Number")
            {
            }
            column(National_ID;"National ID")
            {
            }
            column(PeriodName;PeriodName)
            {
            }
            dataitem("Payroll Period Transaction";"Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = field("No."),
                              "Payroll Period" = field("Pay Period Filter");
                DataItemTableView = sorting("Employee Code","Group Order","Sub Group Order");
                column(Group_Order;"Group Order")
                {
                }
                column(Sub_Group_Order;"Sub Group Order")
                {
                }
                column(Group_Text;"Group Text")
                {
                }
                column(Transaction_Code;"Transaction Code")
                {
                }
                column(Transaction_Name;"Transaction Name")
                {
                }
                column(Amount;Amount)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    if PayrollTransactionCode.Get("Payroll Period Transaction"."Transaction Code") then begin
                if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Deduction then
                if not PayrollTransactionCode."Show on Payroll Summary" then
                    CurrReport.Skip();
                end;
                if "Payroll Period Transaction"."Transaction Code" = 'REGPAY' then
                CurrReport.Skip();
                end;
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("Net Pay","Gross Pay");
                if "Net Pay" > 0 then
                SNo := SNo + 1
                else
                CurrReport.Skip();
                
            end;
            trigger OnPreDataItem()
            begin
                SetRange("Pay Period Filter", PayrollPeriod);
                SetRange("Type of Employee", Employee."Type of Employee"::Secondment);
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

        PayrollPeriod: Date;
       
        Emp: Record Employee;
        Department:Text;
        PeriodName: Text;
        SNo: Integer;
        PayrollTransactionCode: Record "Payroll Transaction Code";
}
