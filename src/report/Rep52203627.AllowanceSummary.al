report 52203627 "Allowance Summary"
{
    Caption = 'Allowance Summary';
    RDLCLayout = './ssrs/AllowanceSummary.rdl';
    UseRequestPage = true;
    PreviewMode = PrintLayout;
    dataset
    {
        dataitem(RequestHeader; "Request Header")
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
             column(No_;"No.")
            {
          
            }
            column(Purpose; Purpose)
            {
            }
            column(PayrollPeriod;"Payroll Period")
            {
               
            }
              column(PeriodName; PeriodName)
            {
              
            }
            dataitem("Request Lines";"Request Lines")
            {
                DataItemLink = "Request No"= field("No.");
                DataItemTableView = sorting("Request No", "Employee No");
                DataItemLinkReference = RequestHeader;
                column(EmployeeNo; "Employee No")
                {
                }
                column(Employee_Name;"Employee Name")
                {
            
                }
                column(TransactionCode; "PD Transaction Code")
                {
                }
                column(transactionName; TransactionName)
                {
                }
                column(AccountNo; "Account No")
                {
                }
                column(AccountName; "Account Name")
                {
                }
                column(Daily_Rate;"Daily Rate")
                {
                  
                }
                column(No_Days;"No Days")
                {
                    
                }
                column(Amount; Amount)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    PerDiemRates.Reset();
                    PerDiemRates.SetRange("Transaction Code", "PD Transaction Code");
                    if PerDiemRates.FindFirst() then
                        TransactionName := PerDiemRates."Transaction Name"
                    else
                        TransactionName := '';
                end;
                
            }
            trigger OnAfterGetRecord()
        begin
            PeriodName := Format("Payroll Period", 0, '<Month Text>') + ' ' + Format(Date2DMY("Payroll Period", 3));
        end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
              
            }
        }
       
    }
      trigger OnPreReport()
    begin
        //if PayrollPeriod = 0D then Error('Please Specify the payroll period');
        //PeriodName := Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3));
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
    var
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PeriodName: Text[30];
        PayrollPeriod: Date;
        TransactionName: Text[100];
        PerDiemRates: Record "Per Diem Rates";
}
